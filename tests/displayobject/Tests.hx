import utest.Runner;
import utest.ui.Report;

class Tests
{
	public static function main()
	{
		var runner = new Runner();
		runner.addCase(new BitmapTest());
		runner.addCase(new BlendModeTest());
		runner.addCase(new DisplayObjectContainerTest());
		runner.addCase(new DisplayObjectTest());
		#if !flash
		runner.addCase(new DrawCommandTest());
		#end
		runner.addCase(new FocusEventTest());
		runner.addCase(new InteractiveObjectTest());
		runner.addCase(new PixelSnappingTest());
		runner.addCase(new ShapeTest());
		runner.addCase(new SpriteTest());
		runner.onTestStart.add(function(handler)
		{
			Sys.println("START " + Type.getClassName(Type.getClass(handler.fixture.target)) + "." + handler.fixture.method);
			Sys.stdout().flush();
		});
		Report.create(runner);
		runner.run();
	}
}
