Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC0760D31CD
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IB0KCwWL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7CBD10EE3A;
	Mon, 21 Dec 2026 17:47:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7253F10EE0B;
 Mon, 21 Dec 2026 17:47:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 582E64174A;
 Mon, 21 Dec 2026 17:47:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8B401F000D9;
 Mon, 21 Dec 2026 17:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875245;
 bh=qVdEUQo9C+CzLbsNVG8SSiSeHdD/J80B4HxGppnZUBQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IB0KCwWLimtM/eOoP9N/rIZvItWjAvL0mmDUlWo1xSaJnh+hhhikPcyi7k3l+DeT4
 2cTzQqaWCNGqDCTIeEngK/GdCJ/ml4WcrxRTGBTNbcDI2Nit9I0SvX1aFpr0lUVNLw
 vPn7wUTBL5ACDzadWrvxXZBT+oJaI5X4S3IuVY4TAsB/jgJr757nAv7cgB2leqOXR4
 S/fWhwWcu71s1oy4t4N6zyUoViTe3qTG6wCyC8s+CGoeP9VFivXnhmm6zZtvc5lQfw
 ha8MDuy2nUrpUbiQaGdUk6eNuHjfam8uqv4ikR7z3CazA5kikUo2DBvMvqWG9hTRxd
 b0pFv9zOUFdNA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xilin Wu <sophon@radxa.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Sasha Levin <sashal@kernel.org>, robdclark@gmail.com,
 quic_abhinavk@quicinc.com, dmitry.baryshkov@linaro.org, airlied@gmail.com,
 daniel@ffwll.ch, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/msm/dp: Serialize HPD state updates
Date: Mon, 21 Dec 2026 12:07:12 -0500
Message-ID: <20261221171316.1184659-1117-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xilin Wu <sophon@radxa.com>

[ Upstream commit 62c6146e5fde2e47f051dd2aa29b99bc469349bf ]

The plug and detect paths hold plugged_lock while accessing the sink
state, but IRQ-HPD processing updates the same state without that lock.
Unplug also changes the video-test flag and AUX transfer gate before
acquiring the lock.

Cover those updates with plugged_lock so that users of the connection
lock cannot observe partially updated HPD state. This also lets stream
failure cleanup decide whether to preserve AUX while excluding HPD
processing.

Assisted-by: LLM
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/757251/
Link: https://lore.kernel.org/r/20260930-msm-dp-hdr10-v1-4-dbbf8b2b42bc@radxa.com
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# drm/msm/dp: Serialize HPD state updates (upstream 62c6146e5fde2),
checked against v7.3.6

**Verdict: YES.** It is a 5-line locking fix, reviewed by the
maintainer, that closes a real race in this tree's HPD code. It applies
cleanly and needs nothing else. Nobody has reported hitting the race, so
the benefit is moderate.

## Phase 1: Commit message

- **1.1** Subsystem is `drm/msm/dp`. The verb is "Serialize", which
  means adding locking. The claimed intent is to make the IRQ-HPD and
  unplug state updates take `plugged_lock`.
- **1.2** Tags:
  - Signed-off-by: Xilin Wu, and Dmitry Baryshkov as committer.
  - Reviewed-by: Dmitry Baryshkov, the msm DP maintainer.
  - `Assisted-by: LLM`.
  - Patchwork and Link tags point to the msm-dp-hdr10 v1 series, patch
    4/13.
  - No Reported-by, Tested-by, Fixes or Cc: stable.
- **1.3** The plug and detect paths hold `plugged_lock` while touching
  sink state. IRQ-HPD processing changes the same state without it.
  Unplug flips `video_test` and the AUX transfer gate before taking the
  lock. The message says partially updated HPD state can be observed.
  The last sentence ("lets stream failure cleanup decide…") refers to
  patch 5, which was not applied.
- **1.4** This is a race fix. The commit text names no concrete symptom.

## Phase 2: Diff

- **2.1** One file, `dp_display.c`, +4/-1. Two functions change:
  `msm_dp_hpd_unplug_handle()` and `msm_dp_irq_hpd_handle()`. It is a
  single-file surgical fix.
- **2.2** Hunk by hunk:
  - **Unplug:** the existing `guard(mutex)` moves from after the
    `video_test`/`msm_dp_aux_enable_xfers(false)` lines to the top of
    the function.
  - **IRQ-HPD:** adds `guard(mutex)(&dp->plugged_lock)` for the whole
    handler. That handler calls `msm_dp_link_process_request()`, then
    either `msm_dp_display_process_hpd_high()` or
    `msm_dp_display_handle_irq_hpd()`.
- **2.3** The category is a synchronization (race) fix.
  - `msm_dp_bridge_hpd_notify()` is reached from two contexts:
    - the IRQ thread (`msm_dp_display_irq_thread` →
      `drm_bridge_hpd_notify`), which holds no outer lock;
    - the probe path (`drm_bridge_connector_detect()` calls `hpd_notify`
      after `->detect` returns).
  - So the two contexts can run concurrently. For example, the IRQ
    thread's `irq_hpd_handle` → `process_hpd_high` can run at the same
    time as probe-context `plug_handle` → `process_hpd_high`.
  - Both paths call `drm_edid_connector_update()`. That calls
    `drm_property_replace_global_blob()`, which reads `*replace`, puts
    the old blob and stores the new one with no locking
    (`drm_property.c:704-722`). Two concurrent updaters can put the same
    old EDID blob twice, which is a use-after-free.
  - They also rewrite `display_info` and the `panel`/`link` fields
    concurrently.
  - Unplug disabling AUX transfers outside the lock can also break a
    `detect()` that holds the lock in the middle of its AUX transfers.
- **2.4** The fix is obviously correct. It reuses the lock that
  `plug_handle` already holds around the same `process_hpd_high()` work.
  - Lock ordering: `detect` takes connection_mutex then `plugged_lock`.
    The IRQ thread takes `plugged_lock` only after
    `drm_bridge_connector_handle_hpd` has released mode_config.mutex.
  - The code under the lock (`dp_ctrl.c` link maintenance, `dp_link.c`
    `psm_mutex`) takes no modeset locks.
  - AUX completions are handled in the hard IRQ handler
    (`msm_dp_ctrl_isr`, `dp_display.c:987`), so holding the mutex in the
    IRQ thread cannot block them.
  - The only remaining risk is somewhat longer lock hold times.

## Phase 3: Git history

- **3.1** Blame: the unlocked code comes from `5043357e75ba7`
  ("drm/msm/dp: rework HPD handling") and `3ea2d1c3d1547` ("turn
  link_ready into plugged"), both from May 2026. Both are in v7.2 and
  therefore in v7.3.
- **3.2** No Fixes tag. The effective origin is the v7.2 HPD rework
  above.
- **3.3** `dp_display.c` in v7.3.6 is identical to the upstream parent
  of `62c6146e5fde2` (`git diff` gives 0 changed lines). There is no
  follow-up fix or revert in mainline.
- **3.4** The author contributes to the subsystem but is not the
  maintainer. The maintainer reviewed and applied the patch.
- **3.5** No dependencies. Upstream applied only patches 4 and 11 out of
  13, and this one stands alone.

## Phase 4: Mailing list

- **4.1** `b4 dig` finds it as v1 [PATCH 04/13] of "drm/msm/dp: Add
  static HDR support for DP and eDP", and v1 is the only revision.
  - Dmitry gave a plain Reviewed-by with no concerns.
  - The b4-ty reply shows only patch 04 applied (`gitlab lumag/msm`
    commit `62c6146e5fde`).
  - Patch 11 was applied separately and has a Fixes tag; patch 4 does
    not.
- **4.2** The subsystem maintainer reviewed it.
- **4.3** No bug report exists. The race was found by code analysis.
- **4.4** The rest of the series (HDR feature work) is not needed, and
  the cover letter says patches 3-5 are only meant to work together.
  This patch's diff touches nothing those patches add.
- **4.5** The Sashiko AI review in the thread targets patch 3's PHY-
  ownership flags, not this patch. Nothing in the thread argues against
  this one.

## Phase 5: Code semantics

- **5.1** Functions changed: `msm_dp_hpd_unplug_handle` and
  `msm_dp_irq_hpd_handle`.
- **5.2** Callers:
  - `irq_hpd_handle`: only `msm_dp_bridge_hpd_notify`.
  - `unplug_handle`: `hpd_notify` and
    `msm_dp_display_atomic_post_disable` (eDP).
  - Neither caller holds `plugged_lock`; its only other users are at
    lines 412, 461 and 905. So there is no self-deadlock.
- **5.3** Callees: AUX DPCD and EDID reads, `drm_edid_connector_update`,
  and `msm_dp_ctrl_handle_sink_request` (link maintenance and PHY
  tests).
- **5.4** The race needs a hardware HPD or IRQ_HPD event at the same
  time as userspace connector probing. That combination is normal on
  dock or hub plug, because the hotplug uevent makes the compositor run
  detect, which runs `plug_handle`.
- **5.5** After this patch, all three msm callers of
  `drm_edid_connector_update` run under `plugged_lock`.

## Phase 6: Local tree

- **6.1** The buggy code is present in v7.3.6 and was introduced in
  v7.2.
- **6.2** `git apply --check` succeeds (exit 0), so the patch applies
  cleanly.
- **6.3** No equivalent fix is already in the tree.

## Phase 7: Subsystem

- The msm DP driver is important on Snapdragon laptops and phones,
  including x1e80100.
- The subsystem is very actively developed.

## Phase 8: Impact and risk

- **Who is affected:** users of Qualcomm DP and eDP, which needs
  CONFIG_DRM_MSM.
- **Trigger:** an HPD IRQ racing connector probing. It is timing-
  dependent, and physical plug events are needed.
- **Failure mode:**
  - Inconsistent sink and EDID state.
  - A possible double put of the EDID blob, which is a UAF.
  - AUX transfers disabled while `detect()` is still using them.
  - Severity is MEDIUM-HIGH, but no crash has been observed.
- **Risk:** very low (5 lines, the same lock already used for the same
  work in the plug path, ordering checked). The benefit is moderate.

## Phase 9: Synthesis

**For backporting:**
- It is a real race in code shipped in this tree.
- The fix is tiny, obviously correct and reviewed by the maintainer.
- It applies cleanly with no dependencies.
- The lock-order analysis is clean.

**Against backporting:**
- There is no report or reproducer.
- It came from a feature series, partly as preparation for a later
  patch.
- It has no Fixes tag and went through -next rather than -fixes.
- It does not serialize `handle_sink_request` against atomic
  enable/disable, so it is a partial fix.

**Stable rules checklist:**
1. Obviously correct: PASS.
2. Real bug: PASS. Found by code analysis; the concurrent paths were
   verified in the source.
3. Important: PASS, borderline. Possible UAF or state corruption.
4. Small: PASS (+4/-1).
5. No new features: PASS.
6. Applies to this tree: PASS.

No exception category applies.

## Verification

- [Phase 1] Read the full upstream message with `git show
  62c6146e5fde2`. Tags are as listed above, with no Fixes or Cc: stable.
- [Phase 2] Read both handlers, `detect` (lines 889-964) and
  `hpd_notify` (lines 1541-1573) in the local tree.
- [Phase 2] Read `drm_bridge_connector.c` lines 143-226. `hpd_notify` is
  called both from the `hpd_cb` IRQ path and after `->detect`.
- [Phase 2] Read `drm_property_replace_global_blob`
  (`drm_property.c:691-730`) and `_drm_edid_connector_property_update`.
  Neither takes a lock.
- [Phase 2] Checked `dp_ctrl.c` and `dp_link.c` for locks: only
  `psm_mutex` in `dp_link.c:800`.
- [Phase 3] `git blame`: the code comes from `5043357e75ba7` and
  `3ea2d1c3d1547`. `git merge-base --is-ancestor` puts `3ea2d1c` in v7.2
  and v7.3.
- [Phase 3] `git diff 62c6146e5fde2~1 HEAD -- dp_display.c` shows no
  differences. No follow-up or revert of `62c6146e5fde` exists in
  mainline.
- [Phase 3] `62c6146e5fde2` is in v7.4-rc1.
- [Phase 4] `b4 dig -a` and `-m`: single v1 of a 13-patch series.
  Reviewed-by from Dmitry; b4-ty applied only 04 (and 11 separately).
  The Sashiko review concerns patch 3. No NAKs, no stable discussion.
- [Phase 6] `git describe` gives v7.3.6. `git format-patch -1
  62c6146e5fde2 | git apply --check` exits 0.
- UNVERIFIED: whether the EDID blob double put has ever happened in
  practice. No report was found, and the window inside
  `replace_global_blob` is narrow, so this did not drive the verdict.

**YES**

 drivers/gpu/drm/msm/dp/dp_display.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 4dcbd9b99d06b..3ca039ff57b86 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -450,6 +450,8 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 {
 	struct platform_device *pdev = dp->msm_dp_display.pdev;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	dp->panel->video_test = false;
 
 	msm_dp_aux_enable_xfers(dp->aux, false);
@@ -458,7 +460,6 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
-	guard(mutex)(&dp->plugged_lock);
 	if (!dp->plugged)
 		return 0;
 
@@ -500,6 +501,8 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 	u32 sink_request;
 	int rc = 0;
 
+	guard(mutex)(&dp->plugged_lock);
+
 	/* irq_hpd can happen at either connected or disconnected state */
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d, sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
-- 
2.53.0

