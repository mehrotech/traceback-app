import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../providers/app_state.dart';
import '../data/sample_data.dart';
import '../theme/colors.dart';
import '../models/feed_item.dart';
import '../utils/format.dart';

class PostCreationScreen extends StatelessWidget {
  const PostCreationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final isMissing = state.postType == ItemType.missing;
    final steps = isMissing ? ['Type', 'Photos', 'Person Details', 'Last Seen', 'Identification', 'Reward', 'Review'] : ['Type', 'Photos', 'Details', 'Location', 'Security', 'Reward', 'Review'];

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          _buildTopBar(context, state, steps),
          _buildStepper(state),
          Expanded(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(20, 16, 20, 100), child: _buildStep(state))),
          _buildBottomActions(context, state),
        ]),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, AppState state, List<String> steps) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(children: [
        GestureDetector(
          onTap: () => state.postBack(),
          child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]), child: const Icon(Icons.arrow_back, color: AppColors.ink700, size: 20)),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Create Post', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.ink900)),
          Text('Step ${state.postStep} of 7 — ${steps[state.postStep - 1]}', style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
        ])),
      ]),
    );
  }

  Widget _buildStepper(AppState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(children: List.generate(7, (i) {
        final n = i + 1;
        final isDone = n < state.postStep;
        final isActive = n == state.postStep;
        return Expanded(child: Row(children: [
          Container(
            width: 28, height: 28,
            decoration: BoxDecoration(
              color: isDone ? AppColors.brand : isActive ? Colors.white : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: isDone ? AppColors.brand : isActive ? AppColors.brand : AppColors.ink300, width: 2),
              boxShadow: isActive ? [BoxShadow(color: AppColors.brand.withOpacity(0.12), blurRadius: 8)] : null,
            ),
            child: Center(child: isDone ? const Icon(Icons.check, size: 12, color: Colors.white) : Text('$n', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: isActive ? AppColors.brand : AppColors.ink500))),
          ),
          if (i < 6) Expanded(child: Container(height: 2, color: isDone ? AppColors.brand : AppColors.ink300)),
        ]));
      })),
    );
  }

  Widget _buildStep(AppState state) {
    switch (state.postStep) {
      case 1: return _StepType(state);
      case 2: return _StepPhotos(state);
      case 3: return state.postType == ItemType.missing ? _StepPersonDetails(state) : _StepItemDetails(state);
      case 4: return _StepLocation(state);
      case 5: return state.postType == ItemType.missing ? _StepIdentification(state) : _StepSecurity(state);
      case 6: return _StepReward(state);
      case 7: return _StepReview(state);
      default: return const SizedBox();
    }
  }

  Widget _buildBottomActions(BuildContext context, AppState state) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), border: Border(top: BorderSide(color: AppColors.ink300.withOpacity(0.4)))),
      child: Row(children: [
        Expanded(child: OutlinedButton(
          onPressed: () => state.postBack(),
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          child: Text(state.postStep == 1 ? 'Cancel' : 'Back'),
        )),
        const SizedBox(width: 12),
        Expanded(child: ElevatedButton(
          onPressed: () {
            if (state.postStep == 7) {
              state.submitPost();
            } else {
              if (state.postStep == 1 && state.postType == null) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Choose a post type'), backgroundColor: AppColors.alert));
                return;
              }
              state.postNext();
            }
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.brand, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(state.postStep == 7 ? 'Submit Post' : 'Next', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
            const SizedBox(width: 4),
            const Icon(Icons.arrow_forward, size: 12, color: Colors.white),
          ]),
        )),
      ]),
    );
  }
}

class _StepType extends StatelessWidget {
  final AppState state;
  const _StepType(this.state);

  @override
  Widget build(BuildContext context) {
    final types = [
      (ItemType.lost, 'Lost Item', 'I lost something & need help finding it', FontAwesomeIcons.magnifyingGlass, 8),
      (ItemType.found, 'Found Item', 'I found something & want to return it', FontAwesomeIcons.handHoldingHeart, 1),
      (ItemType.missing, 'Missing Person', 'Report a missing family member or friend', FontAwesomeIcons.user, 8),
    ];

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('What are you posting?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      const Text('Choose the type of post you want to create', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 20),
      ...types.map((t) {
        final isActive = state.postType == t.$1;
        final colors = AppColors.gradientColors(t.$5);
        return GestureDetector(
          onTap: () { state.setPostType(t.$1); Future.delayed(const Duration(milliseconds: 150), () => state.postNext()); },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: isActive ? Border.all(color: AppColors.brand, width: 2) : null, boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
            child: Row(children: [
              Container(width: 56, height: 56, decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(16)), child: Center(child: FaIcon(t.$4, size: 22, color: Colors.white))),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text(t.$2, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.ink900)),
                  if (t.$1 == ItemType.missing) Container(margin: const EdgeInsets.only(left: 8), padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppColors.alertLight, borderRadius: BorderRadius.circular(999)), child: const Text('URGENT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.alertDark))),
                ]),
                const SizedBox(height: 2),
                Text(t.$3, style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
              ])),
              const Icon(Icons.chevron_right, color: AppColors.ink300),
            ]),
          ),
        );
      }),
    ]);
  }
}

class _StepPhotos extends StatelessWidget {
  final AppState state;
  const _StepPhotos(this.state);

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Add photos', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      const Text('Clearer photos = faster matches. Add up to 5 images.', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 20),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 12, crossAxisSpacing: 12),
        itemCount: state.postImageGrads.length + (state.postImageGrads.length < 5 ? 1 : 0),
        itemBuilder: (_, i) {
          if (i < state.postImageGrads.length) {
            final colors = AppColors.gradientColors(state.postImageGrads[i]);
            return Container(
              decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(16)),
              child: Stack(children: [
                Center(child: Icon(Icons.image, size: 28, color: Colors.white.withOpacity(0.8))),
                Positioned(top: 6, right: 6, child: GestureDetector(
                  onTap: () => state.removePostImage(i),
                  child: Container(width: 28, height: 28, decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.close, size: 11, color: Colors.white)),
                )),
                if (i == 0) Positioned(bottom: 6, left: 6, child: Container(padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: AppColors.brandLight, borderRadius: BorderRadius.circular(999)), child: const Text('Cover', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.brandDark)))),
              ]),
            );
          }
          return GestureDetector(
            onTap: () => state.addPostImage(),
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.ink300, style: BorderStyle.solid, width: 2)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.add, size: 20, color: AppColors.ink500),
                const SizedBox(height: 4),
                Text('Add Photo', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.ink500)),
              ]),
            ),
          );
        },
      ),
      const SizedBox(height: 20),
      Row(children: [
        Expanded(child: OutlinedButton.icon(onPressed: () => state.addPostImage(), icon: const Icon(Icons.camera_alt, color: AppColors.brand), label: const Text('Camera'), style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), padding: const EdgeInsets.symmetric(vertical: 14)))),
        const SizedBox(width: 12),
        Expanded(child: OutlinedButton.icon(onPressed: () => state.addPostImage(), icon: const Icon(Icons.image, color: AppColors.brand), label: const Text('Gallery'), style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), padding: const EdgeInsets.symmetric(vertical: 14)))),
      ]),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.brandLight.withOpacity(0.6), borderRadius: BorderRadius.circular(16)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.lightbulb, size: 16, color: AppColors.brandDark),
          const SizedBox(width: 8),
          Expanded(child: Text.rich(TextSpan(children: [
            TextSpan(text: 'Tip: ', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.brandDark)),
            TextSpan(text: "Don't show identifying details in public photos. Use those as security questions instead.", style: TextStyle(fontSize: 12, color: AppColors.brandDark)),
          ]))),
        ]),
      ),
    ]);
  }
}

class _StepItemDetails extends StatelessWidget {
  final AppState state;
  const _StepItemDetails(this.state);

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Item details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      const Text('Add a clear title and description', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 20),
      const Text('Title', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
      const SizedBox(height: 6),
      TextField(onChanged: (v) => state.setPostTitle(v), decoration: const InputDecoration(hintText: 'e.g. iPhone 13 Pro Sierra Blue')),
      const SizedBox(height: 12),
      const Text('Description', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
      const SizedBox(height: 6),
      TextField(onChanged: (v) => state.setPostDesc(v), maxLines: 4, decoration: const InputDecoration(hintText: 'Describe color, brand, last seen, distinguishing features…')),
      const SizedBox(height: 12),
      const Text('Category', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
      const SizedBox(height: 8),
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        children: SampleData.categories.where((c) => c.id != 'person').map((c) {
          final isActive = state.postCat == c.id;
          final colors = AppColors.gradientColors(c.gradIndex);
          return GestureDetector(
            onTap: () => state.setPostCat(c.id),
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: isActive ? AppColors.brand : AppColors.ink300.withOpacity(0.5)), color: isActive ? AppColors.brandLight : Colors.white),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                FaIcon(_catIcon(c.iconCode), size: 18, color: isActive ? AppColors.brand : AppColors.ink700),
                const SizedBox(height: 4),
                Text(c.label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: isActive ? AppColors.brand : AppColors.ink700)),
              ]),
            ),
          );
        }).toList(),
      ),
    ]);
  }

  IconData _catIcon(String code) {
    switch (code) {
      case 'mobile_screen': return FontAwesomeIcons.mobileScreen;
      case 'wallet': return FontAwesomeIcons.wallet;
      case 'key': return FontAwesomeIcons.key;
      case 'id_card': return FontAwesomeIcons.idCard;
      case 'bag_shopping': return FontAwesomeIcons.bagShopping;
      case 'paw': return FontAwesomeIcons.paw;
      case 'user': return FontAwesomeIcons.user;
      default: return FontAwesomeIcons.box;
    }
  }
}

class _StepPersonDetails extends StatelessWidget {
  final AppState state;
  const _StepPersonDetails(this.state);

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Person details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      const Text('Provide accurate information to help identify them', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 20),
      const Text('Full Name', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
      const SizedBox(height: 6),
      TextField(onChanged: (v) => state.setPostPersonName(v), decoration: const InputDecoration(hintText: 'e.g. Ahmed Raza')),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Age', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)), const SizedBox(height: 6), TextField(onChanged: (v) => state.setPostAge(v), keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'e.g. 8'))])),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Gender', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)), const SizedBox(height: 6), DropdownButtonFormField(items: ['Male', 'Female', 'Other'].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(), onChanged: (v) => state.setPostGender(v ?? ''), decoration: const InputDecoration(hintText: 'Select'))])),
      ]),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Height', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)), const SizedBox(height: 6), TextField(onChanged: (v) => state.setPostHeight(v), decoration: const InputDecoration(hintText: "e.g. 4'2\""))])),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Complexion', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)), const SizedBox(height: 6), TextField(onChanged: (v) => state.setPostComplexion(v), decoration: const InputDecoration(hintText: 'e.g. Wheatish'))])),
      ]),
      const SizedBox(height: 12),
      const Text('Additional Context', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
      const SizedBox(height: 6),
      TextField(onChanged: (v) => state.setPostDesc(v), maxLines: 3, decoration: const InputDecoration(hintText: 'Describe circumstances of going missing…')),
    ]);
  }
}

class _StepLocation extends StatelessWidget {
  final AppState state;
  const _StepLocation(this.state);

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Pin location', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      const Text('Last seen / found location helps match nearby users', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 16),
      Container(
        height: 224,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: LinearGradient(colors: [Color(0xFFEAF1EB), Color(0xFFDDE7E0)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Stack(children: [
          Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(width: 64, height: 64, decoration: BoxDecoration(color: AppColors.brand.withOpacity(0.15), shape: BoxShape.circle), child: const Center(child: Icon(Icons.location_on, color: AppColors.alert, size: 44))),
          ])),
          Positioned(top: 12, right: 12, child: Container(width: 40, height: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.12), blurRadius: 20)]), child: const Icon(Icons.my_location, color: AppColors.brand, size: 20))),
          Positioned(bottom: 12, left: 12, right: 12, child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              const Icon(Icons.push_pin, color: AppColors.brand, size: 16),
              const SizedBox(width: 8),
              Expanded(child: TextField(onChanged: (v) => state.setPostLoc(v), decoration: const InputDecoration.collapsed(hintText: 'E.g. Liberty Market, Lahore', hintStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)))),
            ]),
          )),
        ]),
      ),
      const SizedBox(height: 20),
      Center(child: GestureDetector(
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.location_on, color: AppColors.brand, size: 16),
          const SizedBox(width: 4),
          Text('Use my current location', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.brand)),
        ]),
      )),
    ]);
  }
}

class _StepSecurity extends StatelessWidget {
  final AppState state;
  const _StepSecurity(this.state);

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Security questions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      Text.rich(TextSpan(children: [TextSpan(text: 'Add 2 questions only the real owner would know. '), TextSpan(text: 'Required for items.', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.alert))])),
      const SizedBox(height: 20),
      _questionCard(1, state),
      const SizedBox(height: 12),
      _questionCard(2, state),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(16)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.shield, size: 16, color: Color(0xFFF57F17)),
          const SizedBox(width: 8),
          Expanded(child: Text('Answers stay private. Claimants must answer them correctly before contact info is unlocked.', style: TextStyle(fontSize: 12, color: Color(0xFFF57F17)))),
        ]),
      ),
    ]);
  }

  Widget _questionCard(int n, AppState state) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 24, height: 24, decoration: BoxDecoration(color: AppColors.brand, shape: BoxShape.circle), child: Center(child: Text('$n', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)))),
          const SizedBox(width: 8),
          const Text('Question', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink900)),
        ]),
        const SizedBox(height: 8),
        TextField(onChanged: (v) => n == 1 ? state.setPostQ1(v) : state.setPostQ2(v), decoration: InputDecoration(hintText: n == 1 ? 'e.g. Phone case color?' : 'e.g. Last seen location detail?')),
        const SizedBox(height: 12),
        Row(children: [const Icon(Icons.key, size: 12, color: AppColors.ink500), const SizedBox(width: 4), const Text('Correct answer (private)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700))]),
        const SizedBox(height: 8),
        TextField(onChanged: (v) => n == 1 ? state.setPostA1(v) : state.setPostA2(v), decoration: InputDecoration(hintText: n == 1 ? 'e.g. Black with dragon sticker' : 'e.g. Salt n Pepper food court')),
      ]),
    );
  }
}

class _StepIdentification extends StatelessWidget {
  final AppState state;
  const _StepIdentification(this.state);

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Identification', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      const Text('Specific details to help others recognize them', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 20),
      const Text('Last seen wearing', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
      const SizedBox(height: 6),
      TextField(onChanged: (v) => state.setPostWearing(v), maxLines: 2, decoration: const InputDecoration(hintText: 'e.g. White shalwar kameez, blue sneakers')),
      const SizedBox(height: 12),
      const Text('Identifying marks', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.ink700)),
      const SizedBox(height: 6),
      TextField(onChanged: (v) => state.setPostMarks(v), maxLines: 2, decoration: const InputDecoration(hintText: 'e.g. Small mole on right cheek, scar on left hand')),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.alertLight, borderRadius: BorderRadius.circular(16)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.shield, size: 16, color: AppColors.alert),
          const SizedBox(width: 8),
          Expanded(child: Text('Missing person reports are automatically escalated and broadcasted to users within a 5km radius.', style: TextStyle(fontSize: 12, color: AppColors.alert))),
        ]),
      ),
    ]);
  }
}

class _StepReward extends StatelessWidget {
  final AppState state;
  const _StepReward(this.state);

  @override
  Widget build(BuildContext context) {
    final isMissing = state.postType == ItemType.missing;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Reward (optional)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      Text('Offer a thank-you reward for whoever helps return ${isMissing ? 'your loved one' : 'your item'}', style: const TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
        child: Column(children: [
          const Text('Reward Amount', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
          const SizedBox(height: 4),
          Text('Rs ${formatNumber(state.postReward)}', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800, color: AppColors.brand)),
          Slider(value: state.postReward.toDouble(), min: 0, max: 100000, divisions: 200, activeColor: AppColors.brand, onChanged: (v) => state.setPostReward(v.round())),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Rs 0', style: TextStyle(fontSize: 10, color: AppColors.ink500)), Text('Rs 50,000', style: TextStyle(fontSize: 10, color: AppColors.ink500)), Text('Rs 100,000', style: TextStyle(fontSize: 10, color: AppColors.ink500))]),
          const SizedBox(height: 16),
          Row(children: [0, 1000, 5000, 10000].map((v) => Expanded(
            child: GestureDetector(
              onTap: () => state.setPostReward(v),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(color: state.postReward == v ? AppColors.brand : AppColors.bgApp, borderRadius: BorderRadius.circular(12)),
                child: Text('Rs ${formatNumber(v)}', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: state.postReward == v ? Colors.white : AppColors.ink700)),
              ),
            ),
          )).toList()),
        ]),
      ),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.brandLight.withOpacity(0.6), borderRadius: BorderRadius.circular(16)),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Icon(Icons.info, size: 16, color: AppColors.brandDark),
          const SizedBox(width: 8),
          Text.rich(TextSpan(children: [TextSpan(text: 'Posts with rewards typically get matched '), TextSpan(text: '3× faster', style: TextStyle(fontWeight: FontWeight.w700))])),
        ]),
      ),
    ]);
  }
}

class _StepReview extends StatelessWidget {
  final AppState state;
  const _StepReview(this.state);

  @override
  Widget build(BuildContext context) {
    final isMissing = state.postType == ItemType.missing;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Review & submit', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink900)),
      const SizedBox(height: 4),
      const Text('Double-check before posting', style: TextStyle(fontSize: 13, color: AppColors.ink500)),
      const SizedBox(height: 20),
      Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.ink900.withOpacity(0.08), blurRadius: 20)]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(height: 176, decoration: BoxDecoration(gradient: LinearGradient(colors: AppColors.gradientColors(state.postImageGrads.isNotEmpty ? state.postImageGrads[0] : 1)), borderRadius: const BorderRadius.vertical(top: Radius.circular(20))), child: Center(child: Icon(Icons.image, size: 60, color: Colors.white.withOpacity(0.8)))),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text((state.postType?.name.toUpperCase() ?? 'LOST'), style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: state.postType == ItemType.lost ? AppColors.alertDark : state.postType == ItemType.found ? AppColors.brandDark : AppColors.alertDark)),
              const SizedBox(height: 8),
              Text(isMissing ? (state.postPersonName.isNotEmpty ? state.postPersonName : 'Unknown Person') : (state.postTitle.isNotEmpty ? state.postTitle : 'Untitled Item'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.ink900)),
              const SizedBox(height: 4),
              Text(state.postDesc.isNotEmpty ? state.postDesc : 'No description.', style: const TextStyle(fontSize: 12, color: AppColors.ink500)),
              const SizedBox(height: 12),
              Row(children: [
                _reviewItem(Icons.location_on, state.postLoc.isNotEmpty ? state.postLoc : SampleData.user.city),
                const SizedBox(width: 16),
                _reviewItem(isMissing ? Icons.person : Icons.tag, isMissing ? (state.postAge.isNotEmpty ? '${state.postAge} yrs' : 'Age unknown') : (state.postCat.isNotEmpty ? state.postCat : 'phone')),
              ]),
              const SizedBox(height: 8),
              Row(children: [
                _reviewItem(isMissing ? Icons.visibility : Icons.key, isMissing ? 'Details provided' : '2 security Qs'),
                const SizedBox(width: 16),
                _reviewItem(Icons.card_giftcard, 'Rs ${formatNumber(state.postReward)}'),
              ]),
            ]),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      Row(children: [
        Checkbox(value: true, onChanged: null, activeColor: AppColors.brand),
        Expanded(child: Text.rich(TextSpan(children: [TextSpan(text: "I confirm the information is accurate and I agree to TraceBack's "), TextSpan(text: 'Community Guidelines', style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.brand))]), style: TextStyle(fontSize: 12, color: AppColors.ink700))),
      ]),
    ]);
  }

  Widget _reviewItem(IconData icon, String text) {
    return Expanded(child: Row(children: [Icon(icon, size: 14, color: AppColors.brand), const SizedBox(width: 6), Flexible(child: Text(text, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, color: AppColors.ink700)))]));
  }
}
