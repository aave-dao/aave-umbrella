
import {Umbrella} from 'src/contracts/umbrella/Umbrella.sol';


contract UmbrellaHarness is Umbrella {
  constructor() Umbrella() {}
}
