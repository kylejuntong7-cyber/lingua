// tracing_instructions.dart
// Comprehensive tracing order instructions for Japanese characters

class StrokeInstruction {
  final String description;
  final String direction;
  final String startPoint;
  final String endPoint;

  StrokeInstruction({
    required this.description,
    required this.direction,
    required this.startPoint,
    required this.endPoint,
  });
}

class TracingInstructions {
  final String character;
  final List<StrokeInstruction> strokes;
  final List<String> tips;

  TracingInstructions({
    required this.character,
    required this.strokes,
    required this.tips,
  });
}

class TracingInstructionsData {
  static final Map<String, Map<String, List<TracingInstructions>>>
  instructions = {
    'hiragana': {
      'vowels': [
        // あ (a)
        TracingInstructions(
          character: 'あ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Curved vertical line with hook',
              direction: 'top to bottom with left curve',
              startPoint: 'center top',
              endPoint: 'bottom left with small hook',
            ),
            StrokeInstruction(
              description: 'Cross stroke',
              direction: 'left to right',
              startPoint: 'middle left of vertical line',
              endPoint: 'extends past right side',
            ),
          ],
          tips: [
            'Start with the top horizontal line',
            'The second stroke curves elegantly to the left',
            'The final cross stroke should extend beyond the vertical line',
            'Keep proportions balanced - not too wide or narrow',
          ],
        ),

        // い (i)
        TracingInstructions(
          character: 'い',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side, slightly below top',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right curved line',
              direction: 'top to bottom with curve',
              startPoint: 'right side at top',
              endPoint: 'curves inward at bottom',
            ),
          ],
          tips: [
            'Two simple vertical strokes',
            'Left stroke is straight and shorter',
            'Right stroke is longer and curves slightly inward',
            'Maintain consistent spacing between strokes',
          ],
        ),

        // う (u)
        TracingInstructions(
          character: 'う',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line with slight curve',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right with small downward curve',
            ),
            StrokeInstruction(
              description: 'Vertical line with hook',
              direction: 'top to bottom',
              startPoint: 'center, below first stroke',
              endPoint: 'bottom with leftward hook',
            ),
          ],
          tips: [
            'First stroke has a gentle downward curve at the end',
            'Second stroke starts below the first and hooks left',
            'The hook at the bottom should be subtle',
            'Overall shape should be balanced and not too wide',
          ],
        ),

        // え (e)
        TracingInstructions(
          character: 'え',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right, slightly shorter',
            ),
          ],
          tips: [
            'Two horizontal lines, like a simplified "E"',
            'Top line is slightly longer than bottom',
            'Keep lines parallel and evenly spaced',
            'Bottom line should not extend as far right',
          ],
        ),

        // お (o)
        TracingInstructions(
          character: 'お',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'left side, below first stroke',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom curved line',
              direction: 'left to right with upward curve',
              startPoint: 'bottom of vertical line',
              endPoint: 'curves up to meet right side',
            ),
          ],
          tips: [
            'Start with horizontal line at top',
            'Vertical line on left side',
            'Bottom stroke curves upward gracefully',
            'Forms an open rectangular shape',
          ],
        ),
      ],

      'k': [
        // か (ka)
        TracingInstructions(
          character: 'か',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'left side, below horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Curved right stroke',
              direction: 'top to bottom with curves',
              startPoint: 'right side, curves and connects',
              endPoint: 'sweeping curve to bottom right',
            ),
          ],
          tips: [
            'Begin with the top horizontal stroke',
            'Left vertical line comes second',
            'Right side has an elegant sweeping curve',
            'The curve should flow naturally from top to bottom',
          ],
        ),

        // き (ki)
        TracingInstructions(
          character: 'き',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top center',
              endPoint: 'extends to right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right diagonal strokes',
              direction: 'diagonal cuts',
              startPoint: 'right side',
              endPoint: 'two crossing diagonal lines',
            ),
          ],
          tips: [
            'Start with horizontal line at top',
            'Vertical line on the left',
            'Right side has two crossing diagonal strokes',
            'Diagonal strokes should cross cleanly',
          ],
        ),

        // く (ku) - Single stroke
        TracingInstructions(
          character: 'く',
          strokes: [
            StrokeInstruction(
              description: 'Curved line',
              direction: 'top to bottom with outward curve',
              startPoint: 'top left',
              endPoint: 'curves out and down to bottom right',
            ),
          ],
          tips: [
            'Single flowing curved stroke',
            'Starts at top left, curves outward',
            'Should have a smooth, natural curve',
            'Not too sharp or too gentle',
          ],
        ),

        // け (ke)
        TracingInstructions(
          character: 'け',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line with curve',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'down with slight rightward curve',
            ),
            StrokeInstruction(
              description: 'Right curved stroke',
              direction: 'curved line',
              startPoint: 'right side',
              endPoint: 'flowing curve downward',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Left side has a curved vertical stroke',
            'Right side flows with a separate curve',
            'Balance the left and right elements',
          ],
        ),

        // こ (ko)
        TracingInstructions(
          character: 'こ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Bottom curved line',
              direction: 'left to right with curve',
              startPoint: 'bottom left',
              endPoint: 'curves gently to right',
            ),
          ],
          tips: [
            'Two horizontal strokes',
            'Top stroke is straight',
            'Bottom stroke has a gentle upward curve',
            'Keep strokes parallel but not identical',
          ],
        ),
      ],

      's': [
        // さ (sa)
        TracingInstructions(
          character: 'さ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right with slight curve down',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Vertical line with hook',
              direction: 'top to bottom',
              startPoint: 'right side, intersecting horizontals',
              endPoint: 'down with leftward hook',
            ),
          ],
          tips: [
            'Three strokes total',
            'Two horizontal lines first',
            'Vertical line connects and hooks left',
            'The hook should be subtle and balanced',
          ],
        ),

        // し (shi) - Single stroke
        TracingInstructions(
          character: 'し',
          strokes: [
            StrokeInstruction(
              description: 'Curved line with hook',
              direction: 'top to bottom with curve and hook',
              startPoint: 'top center',
              endPoint: 'curves down and hooks left at bottom',
            ),
          ],
          tips: [
            'Single flowing stroke',
            'Starts straight, then curves',
            'Ends with a small leftward hook',
            'Should have elegant, flowing motion',
          ],
        ),

        // す (su)
        TracingInstructions(
          character: 'す',
          strokes: [
            StrokeInstruction(
              description: 'Top curved line',
              direction: 'left to right with curve',
              startPoint: 'top left',
              endPoint: 'curves to top right',
            ),
            StrokeInstruction(
              description: 'Bottom line with hook',
              direction: 'horizontal with downward hook',
              startPoint: 'middle left',
              endPoint: 'right with vertical hook down',
            ),
          ],
          tips: [
            'Top stroke curves gently',
            'Bottom stroke has a downward hook',
            'The hook creates the characteristic "su" shape',
            'Keep proportions balanced',
          ],
        ),

        // せ (se)
        TracingInstructions(
          character: 'せ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Curved bottom line',
              direction: 'curved line',
              startPoint: 'connects to middle line',
              endPoint: 'curves down and right',
            ),
          ],
          tips: [
            'Two horizontal lines at top and middle',
            'Bottom stroke curves gracefully',
            'The curve should flow naturally',
            'Maintain good spacing between elements',
          ],
        ),

        // そ (so) - Single stroke
        TracingInstructions(
          character: 'そ',
          strokes: [
            StrokeInstruction(
              description: 'Curved line',
              direction: 'flowing curve',
              startPoint: 'top left',
              endPoint: 'curves right, then down and left',
            ),
          ],
          tips: [
            'Single continuous curved stroke',
            'Creates a sideways "S" like shape',
            'Should flow smoothly without stops',
            'Practice the curve motion several times',
          ],
        ),
      ],

      't': [
        // た (ta)
        TracingInstructions(
          character: 'た',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side, below horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'extends past right',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side of middle line',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Four strokes total',
            'Top horizontal line first',
            'Left vertical, then middle horizontal',
            'Finish with right vertical line',
          ],
        ),

        // ち (chi)
        TracingInstructions(
          character: 'ち',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Curved right stroke',
              direction: 'curved line',
              startPoint: 'right side',
              endPoint: 'curves inward toward center',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Vertical line on left',
            'Right curve creates enclosed feeling',
            'The right curve should not close completely',
          ],
        ),

        // つ (tsu) - Single stroke
        TracingInstructions(
          character: 'つ',
          strokes: [
            StrokeInstruction(
              description: 'Curved line with hook',
              direction: 'curved with leftward hook',
              startPoint: 'top right',
              endPoint: 'curves down and hooks left',
            ),
          ],
          tips: [
            'Single curved stroke',
            'Starts at top right area',
            'Curves down and hooks sharply left',
            'The hook is more pronounced than other characters',
          ],
        ),

        // て (te)
        TracingInstructions(
          character: 'て',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'down with slight curve',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Left vertical line',
            'Bottom horizontal completes the shape',
            'Forms a sideways "T" shape',
          ],
        ),

        // と (to)
        TracingInstructions(
          character: 'と',
          strokes: [
            StrokeInstruction(
              description: 'Vertical line with curve',
              direction: 'top to bottom',
              startPoint: 'left side at top',
              endPoint: 'curves right at bottom',
            ),
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'middle of first stroke',
              endPoint: 'extends to right',
            ),
          ],
          tips: [
            'Curved vertical line first',
            'Horizontal line intersects the curve',
            'The curve should be gentle',
            'Balance the two elements',
          ],
        ),
      ],

      'n': [
        // な (na)
        TracingInstructions(
          character: 'な',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Right curved stroke',
              direction: 'curved vertical',
              startPoint: 'right side',
              endPoint: 'curves down and left',
            ),
          ],
          tips: [
            'Four strokes total',
            'Similar structure to た (ta)',
            'Right side curves instead of straight',
            'The curve gives it the "na" character',
          ],
        ),

        // に (ni)
        TracingInstructions(
          character: 'に',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side, connecting both horizontals',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Two horizontal lines first',
            'Vertical line connects them on the right',
            'Keep horizontal lines parallel',
            'Vertical should be perfectly straight',
          ],
        ),

        // ぬ (nu)
        TracingInstructions(
          character: 'ぬ',
          strokes: [
            StrokeInstruction(
              description: 'Curved line',
              direction: 'flowing curve',
              startPoint: 'top left',
              endPoint: 'curves right and down',
            ),
            StrokeInstruction(
              description: 'Intersecting curved line',
              direction: 'crossing curve',
              startPoint: 'intersects first curve',
              endPoint: 'curves in opposite direction',
            ),
          ],
          tips: [
            'Two intersecting curved strokes',
            'First curve flows right and down',
            'Second curve crosses the first',
            'Creates a complex but balanced shape',
          ],
        ),

        // ね (ne)
        TracingInstructions(
          character: 'ね',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left curved line',
              direction: 'curved vertical',
              startPoint: 'left side',
              endPoint: 'curves down and right',
            ),
            StrokeInstruction(
              description: 'Middle line',
              direction: 'diagonal to horizontal',
              startPoint: 'middle area',
              endPoint: 'connects curves',
            ),
            StrokeInstruction(
              description: 'Right curved line',
              direction: 'final curve',
              startPoint: 'right side',
              endPoint: 'completes the character',
            ),
          ],
          tips: [
            'Complex character with four strokes',
            'Start with top horizontal',
            'Left side curves down and in',
            'Right side balances the composition',
          ],
        ),

        // の (no) - Single stroke
        TracingInstructions(
          character: 'の',
          strokes: [
            StrokeInstruction(
              description: 'Spiral curve',
              direction: 'continuous spiral',
              startPoint: 'outer top',
              endPoint: 'spirals inward to center',
            ),
          ],
          tips: [
            'Single continuous spiral stroke',
            'Start from outside, spiral inward',
            'Should be smooth and circular',
            'Don\'t make it too tight or too loose',
          ],
        ),
      ],
    },

    'katakana': {
      'vowels': [
        // ア (a)
        TracingInstructions(
          character: 'ア',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top left',
              endPoint: 'bottom left diagonal',
            ),
            StrokeInstruction(
              description: 'Right diagonal with horizontal',
              direction: 'diagonal then horizontal',
              startPoint: 'top right',
              endPoint: 'diagonal down, then horizontal left',
            ),
          ],
          tips: [
            'Two strokes forming triangle-like shape',
            'Left stroke is straight diagonal',
            'Right stroke has diagonal and horizontal parts',
            'More angular than hiragana あ',
          ],
        ),

        // イ (i)
        TracingInstructions(
          character: 'イ',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'top right',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Two straight lines',
            'Left line is vertical',
            'Right line is diagonal',
            'Angular and clean compared to hiragana い',
          ],
        ),

        // ウ (u)
        TracingInstructions(
          character: 'ウ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom line with upward end',
              direction: 'horizontal with upturn',
              startPoint: 'bottom left',
              endPoint: 'right with upward curve',
            ),
          ],
          tips: [
            'Three strokes forming frame',
            'Top horizontal first',
            'Left vertical second',
            'Bottom stroke ends with slight upturn',
          ],
        ),

        // エ (e)
        TracingInstructions(
          character: 'エ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right (shorter)',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Three horizontal lines',
            'Top and bottom are longer',
            'Middle line is shortest',
            'Resembles the letter "E"',
          ],
        ),

        // オ (o)
        TracingInstructions(
          character: 'オ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'top right area',
              endPoint: 'diagonal to bottom',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Vertical line on left',
            'Diagonal line on right',
            'More geometric than hiragana お',
          ],
        ),
      ],

      'k': [
        // カ (ka)
        TracingInstructions(
          character: 'カ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line with angle',
              direction: 'vertical then diagonal',
              startPoint: 'left side',
              endPoint: 'down then angles right',
            ),
          ],
          tips: [
            'Two strokes total',
            'Horizontal line first',
            'Second stroke has vertical and diagonal parts',
            'Creates angular "ka" shape',
          ],
        ),

        // キ (ki)
        TracingInstructions(
          character: 'キ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top center',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'upper left',
              endPoint: 'diagonal to lower left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'upper right',
              endPoint: 'diagonal to lower right',
            ),
          ],
          tips: [
            'Three strokes - one horizontal, two diagonal',
            'Horizontal line first',
            'Two diagonal lines create X-like pattern',
            'More angular than hiragana き',
          ],
        ),

        // ク (ku)
        TracingInstructions(
          character: 'ク',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line with angle',
              direction: 'vertical then diagonal',
              startPoint: 'right side of horizontal',
              endPoint: 'down then diagonal left',
            ),
          ],
          tips: [
            'Two strokes forming L-shape',
            'Horizontal line first',
            'Vertical then diagonal second stroke',
            'Angular compared to hiragana く',
          ],
        ),

        // ケ (ke)
        TracingInstructions(
          character: 'ケ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'left of center',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'right of center',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Two diagonal lines below',
            'Creates tent-like or mountain shape',
            'Keep diagonals symmetrical',
          ],
        ),

        // コ (ko)
        TracingInstructions(
          character: 'コ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Two horizontal parallel lines',
            'Top line first',
            'Bottom line second',
            'Simple and clean geometric shape',
          ],
        ),
      ],

      's': [
        // サ (sa)
        TracingInstructions(
          character: 'サ',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical line',
              endPoint: 'extends to right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of vertical line',
              endPoint: 'extends to right',
            ),
          ],
          tips: [
            'Vertical line on left first',
            'Two horizontal lines extend from it',
            'Creates a sideways "F" shape',
            'Keep horizontal lines parallel',
          ],
        ),

        // シ (shi)
        TracingInstructions(
          character: 'シ',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'left side, angled',
              endPoint: 'diagonal down',
            ),
            StrokeInstruction(
              description: 'Middle diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'center, angled',
              endPoint: 'diagonal down parallel to first',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'right side, angled',
              endPoint: 'diagonal down parallel to others',
            ),
          ],
          tips: [
            'Three parallel diagonal lines',
            'All slope in the same direction',
            'Keep consistent spacing between lines',
            'More angular than hiragana し',
          ],
        ),

        // ス (su)
        TracingInstructions(
          character: 'ス',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top right',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Two diagonal lines',
            'Both slope downward from outside to inside',
            'Creates a "V" or funnel shape',
            'Keep lines symmetrical',
          ],
        ),

        // セ (se)
        TracingInstructions(
          character: 'セ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Bottom diagonal line',
              direction: 'diagonal',
              startPoint: 'bottom left',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Two horizontal lines at top',
            'Diagonal line at bottom',
            'Creates stepped appearance',
            'Bottom diagonal distinguishes it from エ',
          ],
        ),

        // ソ (so)
        TracingInstructions(
          character: 'ソ',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal down',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top right',
              endPoint: 'diagonal down, longer than first',
            ),
          ],
          tips: [
            'Two diagonal lines',
            'Right line is longer than left',
            'Both slope in same direction',
            'Creates asymmetrical appearance',
          ],
        ),
      ],

      't': [
        // タ (ta)
        TracingInstructions(
          character: 'タ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top center',
              endPoint: 'extends to right',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'left of horizontal line',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'right of horizontal line',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Horizontal line at top center',
            'Two diagonal lines extending downward',
            'Creates tent or mountain shape',
            'Similar to ケ but with different proportions',
          ],
        ),

        // チ (chi)
        TracingInstructions(
          character: 'チ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'center of horizontal line',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Vertical line from center',
            'Bottom horizontal line',
            'Creates a "T" shape with base',
          ],
        ),

        // ツ (tsu)
        TracingInstructions(
          character: 'ツ',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'upper left',
              endPoint: 'diagonal down',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'upper right',
              endPoint: 'diagonal down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Two diagonal lines at top',
            'Horizontal line at bottom',
            'Creates inverted "V" with base',
            'Different from ソ due to bottom line',
          ],
        ),

        // テ (te)
        TracingInstructions(
          character: 'テ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle of vertical line',
              endPoint: 'extends to right',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Left vertical line',
            'Middle horizontal extends right',
            'Creates "F" shape',
          ],
        ),

        // ト (to)
        TracingInstructions(
          character: 'ト',
          strokes: [
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical line',
              endPoint: 'extends to right',
            ),
          ],
          tips: [
            'Vertical line first',
            'Horizontal line extends from top',
            'Creates simple "T" shape',
            'Clean and geometric',
          ],
        ),
      ],

      'n': [
        // ナ (na)
        TracingInstructions(
          character: 'ナ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Diagonal line',
              direction: 'diagonal',
              startPoint: 'right side of horizontal',
              endPoint: 'diagonal to bottom left',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Vertical line on left',
            'Diagonal connects top right to bottom',
            'Creates triangular enclosed space',
          ],
        ),

        // ニ (ni)
        TracingInstructions(
          character: 'ニ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Two horizontal parallel lines',
            'Top line first',
            'Bottom line second',
            'Identical to コ - context determines meaning',
          ],
        ),

        // ヌ (nu)
        TracingInstructions(
          character: 'ヌ',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal to center',
            ),
            StrokeInstruction(
              description: 'Right curved line',
              direction: 'curved',
              startPoint: 'top right',
              endPoint: 'curves down and left',
            ),
          ],
          tips: [
            'Diagonal line from top left',
            'Curved line from top right',
            'Lines meet in center area',
            'More angular than hiragana ぬ',
          ],
        ),

        // ネ (ne)
        TracingInstructions(
          character: 'ネ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'right side',
              endPoint: 'diagonal to bottom',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Left vertical line',
            'Middle horizontal extends right',
            'Right diagonal completes the character',
          ],
        ),

        // ノ (no)
        TracingInstructions(
          character: 'ノ',
          strokes: [
            StrokeInstruction(
              description: 'Diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Single diagonal stroke',
            'Simple and clean',
            'Slopes from top left to bottom right',
            'Most basic katakana character',
          ],
        ),
      ],

      'h': [
        // ハ (ha)
        TracingInstructions(
          character: 'ハ',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top right',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Two diagonal lines',
            'Both slope downward and outward',
            'Creates inverted "V" shape',
            'Keep lines symmetrical',
          ],
        ),

        // ヒ (hi)
        TracingInstructions(
          character: 'ヒ',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of vertical',
              endPoint: 'extends right',
            ),
          ],
          tips: [
            'Vertical line on left first',
            'Two horizontal lines extend right',
            'Similar to サ but different proportions',
            'Creates "F" shape',
          ],
        ),

        // フ (fu)
        TracingInstructions(
          character: 'フ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line with angle',
              direction: 'vertical then diagonal',
              startPoint: 'right end of horizontal',
              endPoint: 'down then angles left',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Vertical line drops from right end',
            'Line angles left at bottom',
            'Creates "L" shape with angled bottom',
          ],
        ),

        // ヘ (he)
        TracingInstructions(
          character: 'ヘ',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal upward',
              startPoint: 'bottom left',
              endPoint: 'diagonal up to center',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal downward',
              startPoint: 'center peak',
              endPoint: 'diagonal down to bottom right',
            ),
          ],
          tips: [
            'Two diagonal lines meeting at peak',
            'Left line goes up',
            'Right line goes down',
            'Creates mountain or "^" shape',
          ],
        ),

        // ホ (ho)
        TracingInstructions(
          character: 'ホ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'center of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'left of vertical',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'right of vertical',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Vertical line from center',
            'Two diagonal lines from sides',
            'Creates tree-like or anchor shape',
          ],
        ),
      ],

      'm': [
        // マ (ma)
        TracingInstructions(
          character: 'マ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'left end of horizontal',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right end of horizontal',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Left diagonal from horizontal',
            'Right vertical from horizontal',
            'Creates asymmetrical frame',
          ],
        ),

        // ミ (mi)
        TracingInstructions(
          character: 'ミ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Three horizontal parallel lines',
            'Equal spacing between lines',
            'All lines same length',
            'Simple stacked design',
          ],
        ),

        // ム (mu)
        TracingInstructions(
          character: 'ム',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal to center bottom',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'top right',
              endPoint: 'diagonal to center bottom',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Two diagonal lines meeting at bottom',
            'Horizontal line at base',
            'Creates triangular shape with base',
            'Inverted "V" with foundation',
          ],
        ),

        // メ (me)
        TracingInstructions(
          character: 'メ',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal to bottom right',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top right',
              endPoint: 'diagonal to bottom left',
            ),
          ],
          tips: [
            'Two diagonal lines crossing',
            'First line slopes right and down',
            'Second line slopes left and down',
            'Creates "X" pattern',
          ],
        ),

        // モ (mo)
        TracingInstructions(
          character: 'モ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of vertical',
              endPoint: 'extends right',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Left vertical line',
            'Two horizontal lines extend from vertical',
            'Creates "E" shape',
          ],
        ),
      ],

      'y': [
        // ヤ (ya)
        TracingInstructions(
          character: 'ヤ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'left end of horizontal',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'center bottom',
              endPoint: 'extends right',
            ),
          ],
          tips: [
            'Top horizontal line',
            'Left diagonal from horizontal',
            'Bottom horizontal line',
            'Creates stepped appearance',
          ],
        ),

        // ユ (yu)
        TracingInstructions(
          character: 'ユ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Bottom curved line',
              direction: 'curved horizontal',
              startPoint: 'bottom left',
              endPoint: 'curves to bottom right',
            ),
          ],
          tips: [
            'Top horizontal line',
            'Bottom line with gentle curve',
            'Creates smile-like shape',
            'Keep curve subtle and balanced',
          ],
        ),

        // ヨ (yo)
        TracingInstructions(
          character: 'ヨ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side, connecting all horizontals',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Three horizontal lines first',
            'Right vertical line connects all',
            'Creates sideways "E" shape',
            'Keep horizontal lines parallel and evenly spaced',
          ],
        ),
      ],

      'r': [
        // ラ (ra)
        TracingInstructions(
          character: 'ラ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line with angle',
              direction: 'vertical then diagonal',
              startPoint: 'right end of horizontal',
              endPoint: 'down then angles left',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Vertical line from right end',
            'Line angles left at bottom',
            'Similar to フ but different proportions',
          ],
        ),

        // リ (ri)
        TracingInstructions(
          character: 'リ',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Two parallel vertical lines',
            'Left line first',
            'Right line second',
            'Keep lines straight and parallel',
          ],
        ),

        // ル (ru)
        TracingInstructions(
          character: 'ル',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Curved line',
              direction: 'curved',
              startPoint: 'top of vertical',
              endPoint: 'curves right and down',
            ),
          ],
          tips: [
            'Vertical line on left',
            'Curved line from top of vertical',
            'Curve flows right and down',
            'Creates "P" like shape',
          ],
        ),

        // レ (re)
        TracingInstructions(
          character: 'レ',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'left end of horizontal',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Horizontal line at top',
            'Vertical line from left end',
            'Creates "L" shape',
            'Clean geometric design',
          ],
        ),

        // ロ (ro)
        TracingInstructions(
          character: 'ロ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side, connecting horizontals',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side, connecting horizontals',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Two horizontal lines first',
            'Two vertical lines connect them',
            'Creates perfect rectangle',
            'All lines should be straight and parallel',
          ],
        ),
      ],

      'w': [
        // ワ (wa)
        TracingInstructions(
          character: 'ワ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left end of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of vertical',
              endPoint: 'extends right',
            ),
          ],
          tips: [
            'Top horizontal line',
            'Left vertical line',
            'Bottom horizontal extends from vertical',
            'Creates "F" like shape',
          ],
        ),

        // ヲ (wo)
        TracingInstructions(
          character: 'ヲ',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of left vertical',
              endPoint: 'extends right past right vertical',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Two vertical lines from ends',
            'Bottom horizontal extends past right vertical',
            'Creates rectangular frame with extension',
          ],
        ),

        // ン (n)
        TracingInstructions(
          character: 'ン',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top left',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right curved line',
              direction: 'curved',
              startPoint: 'top right',
              endPoint: 'curves down and left',
            ),
          ],
          tips: [
            'Left diagonal line first',
            'Right line curves gracefully',
            'Lines should not connect',
            'Similar to ヌ but different angle',
          ],
        ),
      ],
    },

    'kanji': {
      'numbers': [
        // 一 (ichi - one)
        TracingInstructions(
          character: '一',
          strokes: [
            StrokeInstruction(
              description: 'Single horizontal line',
              direction: 'left to right',
              startPoint: 'left side',
              endPoint: 'right side',
            ),
          ],
          tips: [
            'Single horizontal stroke',
            'Keep the line straight and balanced',
            'Start from left, move steadily to right',
            'Most basic kanji character',
          ],
        ),

        // 二 (ni - two)
        TracingInstructions(
          character: '二',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right (longer than top)',
            ),
          ],
          tips: [
            'Two horizontal lines',
            'Top line first, then bottom',
            'Bottom line should be longer than top',
            'Keep lines parallel and evenly spaced',
          ],
        ),

        // 三 (san - three)
        TracingInstructions(
          character: '三',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle left',
              endPoint: 'middle right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right (longest)',
            ),
          ],
          tips: [
            'Three horizontal lines',
            'Write from top to bottom',
            'Bottom line should be longest',
            'Keep equal spacing between lines',
          ],
        ),

        // 四 (shi/yon - four)
        TracingInstructions(
          character: '四',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right end of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of left vertical',
              endPoint: 'bottom of right vertical',
            ),
            StrokeInstruction(
              description: 'Inner vertical lines',
              direction: 'top to bottom',
              startPoint: 'inside the frame',
              endPoint: 'two short vertical lines',
            ),
          ],
          tips: [
            'Start with outer frame (left, top, right, bottom)',
            'Add two short vertical lines inside',
            'Frame should be rectangular',
            'Inner lines divide the space evenly',
          ],
        ),

        // 五 (go - five)
        TracingInstructions(
          character: '五',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Left vertical line connects top and bottom',
            'Middle horizontal extends from vertical',
            'Creates a structured "5" shape',
          ],
        ),
      ],

      'people': [
        // 人 (jin/hito - person)
        TracingInstructions(
          character: '人',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top center, angled left',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'top to bottom diagonal',
              startPoint: 'top center, angled right',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Two diagonal strokes meeting at top',
            'Left stroke first, then right',
            'Resembles a person walking',
            'Keep the angle balanced and symmetrical',
          ],
        ),

        // 大 (dai/oo - big)
        TracingInstructions(
          character: '大',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'top center',
              endPoint: 'extends horizontally',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'center of horizontal',
              endPoint: 'diagonal to bottom left',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'center of horizontal',
              endPoint: 'diagonal to bottom right',
            ),
          ],
          tips: [
            'Horizontal line at top first',
            'Two diagonal lines from center',
            'Resembles a person with arms spread wide',
            'Symbolizes "big" or "great"',
          ],
        ),

        // 小 (shou/chii - small)
        TracingInstructions(
          character: '小',
          strokes: [
            StrokeInstruction(
              description: 'Center vertical line',
              direction: 'top to bottom',
              startPoint: 'center top',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Left diagonal dot',
              direction: 'diagonal stroke',
              startPoint: 'left side',
              endPoint: 'short diagonal stroke',
            ),
            StrokeInstruction(
              description: 'Right diagonal dot',
              direction: 'diagonal stroke',
              startPoint: 'right side',
              endPoint: 'short diagonal stroke',
            ),
          ],
          tips: [
            'Center vertical line first',
            'Two small diagonal strokes on sides',
            'Strokes should be shorter than 大',
            'Represents something small or little',
          ],
        ),
      ],

      'directions': [
        // 上 (jou/ue - up/above)
        TracingInstructions(
          character: '上',
          strokes: [
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'center',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Left horizontal line',
              direction: 'left to right',
              startPoint: 'left of vertical, upper portion',
              endPoint: 'meets vertical line',
            ),
            StrokeInstruction(
              description: 'Right horizontal line',
              direction: 'left to right',
              startPoint: 'vertical line',
              endPoint: 'extends right',
            ),
          ],
          tips: [
            'Vertical line first',
            'Two horizontal lines at different heights',
            'Upper horizontal is shorter',
            'Points upward direction',
          ],
        ),

        // 下 (ka/shita - down/below)
        TracingInstructions(
          character: '下',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top left',
              endPoint: 'top right',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'center of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right (longer than top)',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Vertical line from center',
            'Bottom horizontal line is longer',
            'Points downward direction',
          ],
        ),

        // 中 (chuu/naka - middle/inside)
        TracingInstructions(
          character: '中',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Center vertical line',
              direction: 'top to bottom',
              startPoint: 'center',
              endPoint: 'straight down through middle',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Left vertical line first',
            'Top horizontal extends right',
            'Center vertical line divides space',
            'Bottom horizontal completes frame',
          ],
        ),
      ],

      'nature': [
        // 日 (nichi/hi - sun/day)
        TracingInstructions(
          character: '日',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right end of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of left vertical',
              endPoint: 'bottom of right vertical',
            ),
          ],
          tips: [
            'Creates a rectangular frame',
            'Represents the sun',
            'All lines should be straight',
            'Keep proportions square-like',
          ],
        ),

        // 月 (getsu/tsuki - moon/month)
        TracingInstructions(
          character: '月',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Middle horizontal line',
              direction: 'left to right',
              startPoint: 'middle of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of vertical',
              endPoint: 'extends right',
            ),
          ],
          tips: [
            'Left vertical line first',
            'Three horizontal lines extend from it',
            'Represents the moon or month',
            'Similar to 日 but open on right side',
          ],
        ),

        // 木 (moku/ki - tree/wood)
        TracingInstructions(
          character: '木',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'upper center',
              endPoint: 'extends horizontally',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'center of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'lower left of vertical',
              endPoint: 'diagonal upward to vertical',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'lower right of vertical',
              endPoint: 'diagonal upward to vertical',
            ),
          ],
          tips: [
            'Horizontal line at top first',
            'Vertical trunk line',
            'Two diagonal lines form roots/branches',
            'Resembles a tree structure',
          ],
        ),

        // 水 (sui/mizu - water)
        TracingInstructions(
          character: '水',
          strokes: [
            StrokeInstruction(
              description: 'Center vertical line',
              direction: 'top to bottom',
              startPoint: 'center',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'upper left',
              endPoint: 'diagonal toward center',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'upper right',
              endPoint: 'diagonal toward center',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
          ],
          tips: [
            'Center vertical line first',
            'Two diagonal lines from top',
            'Bottom horizontal line',
            'Represents flowing water',
          ],
        ),

        // 火 (ka/hi - fire)
        TracingInstructions(
          character: '火',
          strokes: [
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'upper left',
              endPoint: 'diagonal down and right',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'upper right',
              endPoint: 'diagonal down and left',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Two diagonal lines at top first',
            'Two vertical lines below',
            'Resembles flames rising',
            'Represents fire or flame',
          ],
        ),
      ],

      'geography': [
        // 山 (san/yama - mountain)
        TracingInstructions(
          character: '山',
          strokes: [
            StrokeInstruction(
              description: 'Center vertical line',
              direction: 'top to bottom',
              startPoint: 'center top',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'left side',
              endPoint: 'diagonal up to meet center line',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'right side',
              endPoint: 'diagonal up to meet center line',
            ),
          ],
          tips: [
            'Center vertical line first',
            'Two diagonal lines form mountain peaks',
            'Creates triangular mountain shape',
            'Simple but iconic representation',
          ],
        ),

        // 川 (sen/kawa - river)
        TracingInstructions(
          character: '川',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Center vertical line',
              direction: 'top to bottom',
              startPoint: 'center',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side',
              endPoint: 'straight down',
            ),
          ],
          tips: [
            'Three parallel vertical lines',
            'Represents flowing water streams',
            'Keep lines evenly spaced',
            'All lines should be straight and parallel',
          ],
        ),

        // 田 (den/ta - rice field)
        TracingInstructions(
          character: '田',
          strokes: [
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top of vertical',
              endPoint: 'extends right',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right end of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom of left vertical',
              endPoint: 'bottom of right vertical',
            ),
            StrokeInstruction(
              description: 'Center vertical line',
              direction: 'top to bottom',
              startPoint: 'center of top horizontal',
              endPoint: 'center of bottom horizontal',
            ),
          ],
          tips: [
            'Create rectangular frame first',
            'Add center vertical line to divide',
            'Represents divided rice fields',
            'Keep proportions square and balanced',
          ],
        ),

        // 土 (do/tsuchi - earth/soil)
        TracingInstructions(
          character: '土',
          strokes: [
            StrokeInstruction(
              description: 'Horizontal line',
              direction: 'left to right',
              startPoint: 'upper center',
              endPoint: 'extends horizontally',
            ),
            StrokeInstruction(
              description: 'Vertical line',
              direction: 'top to bottom',
              startPoint: 'center of horizontal',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right (longer than top)',
            ),
          ],
          tips: [
            'Top horizontal line first',
            'Vertical line from center',
            'Bottom horizontal line is longer',
            'Represents earth or ground',
          ],
        ),

        // 金 (kin/kane - gold/money)
        TracingInstructions(
          character: '金',
          strokes: [
            StrokeInstruction(
              description: 'Top horizontal line',
              direction: 'left to right',
              startPoint: 'top center',
              endPoint: 'extends horizontally',
            ),
            StrokeInstruction(
              description: 'Left diagonal line',
              direction: 'diagonal',
              startPoint: 'left of horizontal',
              endPoint: 'diagonal down and right',
            ),
            StrokeInstruction(
              description: 'Right diagonal line',
              direction: 'diagonal',
              startPoint: 'right of horizontal',
              endPoint: 'diagonal down and left',
            ),
            StrokeInstruction(
              description: 'Center vertical line',
              direction: 'top to bottom',
              startPoint: 'center',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Left vertical line',
              direction: 'top to bottom',
              startPoint: 'left side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Right vertical line',
              direction: 'top to bottom',
              startPoint: 'right side',
              endPoint: 'straight down',
            ),
            StrokeInstruction(
              description: 'Bottom horizontal line',
              direction: 'left to right',
              startPoint: 'bottom left',
              endPoint: 'bottom right',
            ),
            StrokeInstruction(
              description: 'Bottom center dot',
              direction: 'dot',
              startPoint: 'bottom center',
              endPoint: 'small horizontal stroke',
            ),
          ],
          tips: [
            'Complex character with 8 strokes',
            'Start with top horizontal',
            'Build the upper triangular section',
            'Add vertical lines and bottom elements',
            'Represents precious metal or money',
          ],
        ),
      ],
    },
  };

  // Helper method to get instructions for a specific character
  static TracingInstructions? getInstructions(String character) {
    for (var alphabetMap in instructions.values) {
      for (var categoryList in alphabetMap.values) {
        for (var instruction in categoryList) {
          if (instruction.character == character) {
            return instruction;
          }
        }
      }
    }
    return null;
  }

  // Helper method to get all characters in a category
  static List<TracingInstructions> getCategoryInstructions(
    String alphabet,
    String category,
  ) {
    return instructions[alphabet]?[category] ?? [];
  }

  // Helper method to get all available alphabets
  static List<String> getAvailableAlphabets() {
    return instructions.keys.toList();
  }

  // Helper method to get all categories for an alphabet
  static List<String> getAvailableCategories(String alphabet) {
    return instructions[alphabet]?.keys.toList() ?? [];
  }
}
