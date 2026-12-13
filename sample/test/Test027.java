// for(;;) without a condition (issue #33)
public class Test027{

	public int i;

	public void infinite_for(){
		i = 0;
		for(;;){
			i++;
			if(i == 10) break;
		}
	}

	public int infinite_for_with_init(){
		int j;
		for(j = 0; ; j++){
			if(j == 5) break;
		}
		return j;
	}

	public boolean test(){
		infinite_for();
		if(i != 10) return false;
		if(infinite_for_with_init() != 5) return false;
		return true;
	}

	@synthesijer.rt.unsynthesizable
	public static void main(String... args){
		Test027 o = new Test027();
		System.out.println(o.test());
	}

}
