/**
 * Created on 2025/6/5
 */
package lottie.utils
import ohos.ark_interop_helper.StageContext

public struct LottieContext {
    private var stageContext_: ?StageContext = None
    public var filesDir: String = ""

    public init(stageContext!: ?StageContext = None, filesDir!: String = "") {
    	this.stageContext_ = stageContext
        this.filesDir = filesDir
    }

    public init(abilityContext: AbilityContext) {
    	this.stageContext_ = getStageContext(abilityContext)
        this.filesDir = abilityContext.filesDir
    }

    public mut prop stageContext: StageContext {
        get() {
        	stageContext_.getOrThrow()
        }

        set(v) {
        	stageContext_ = v
        }
    }

    public mut func clear(): Unit {
        stageContext_ = None
        filesDir = ""
    }
}