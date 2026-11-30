Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C55D606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:28 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7691210F191;
	Mon, 30 Nov 2026 15:15:27 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC96710ED82
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:34:27 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-38644aedba1so17180087eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:34:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027667; x=1796632467;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DrbJMvdQtjLSpKpdBOF2Lcz3M14NWUTbn9ZPcPrbLxw=;
 b=OHwnCS84lKuXAomnnKwQ0PfeBxjX/MyXVqo7WuJPSYDLJ8ajEoxxEvM+sSYfVy7vd+
 U9MXn70qBmuYGEfDZENxtSKUTtGNnXyUNvIUrKvRd3mvRpKk6B5zChKPTmnEsfhi20M0
 j0pi/wPOD7J2kh5cO5dVN2ZhTASJV52fm+oRwT6TsO7hnHBLmadJldH57cOsWZ5wcd6K
 aqv3lzQgTm0c96im8dhBG6s44aVeiHZRFltGsSuqYjW0rKI8XnYy33RNYBjuvouEanGX
 yY3hCC7L0bxhlHVlJp/REwIpZI6kWyohE1YGWKGSw9/jAkkAFJKu0th0Sv1zO+MsYbcz
 VmdA==
X-Gm-Message-State: APuU4Z86VLaUw7FDfAZXf+daV9G4R5oOK9isp8O3W5R843LYbSxECUy2
 gfgHaC9OVHchs4WIiWa17kzrm04iLngtu8ueKoVlnGcQXqZ3CWjyRW4j
X-Gm-Gg: AZFdTZe3jAcFwpCk8pC76EPyt9yIV4delt+2UjhppkP656ONZO5hPwpDwMo8+nUxtyn
 NsGF5lAdbtjYmAkJrt+rb4V7oEc5IvfxxpO0VsC8O1IIlyLpidnzOci9Gl/Pe2/CS/+wL2P81PK
 mvDGinFLizvK6aN5Qx/+izqAq2upfZJAWzM6Uso4qkMryR0MySio4l/d9yOX1vYvGlGTQzijOlD
 foHB2RUVPRoD3+p38bENnF+ODV7FWT2/w6rTdaTErsj9/vlrkg0XxOmqGCZGAyXzdZz1rb0IZm0
 qWLILInOjOyXHzXlJWi02W90yaWEB9/ONljBbSC16+q+dkrcl/bWBECneprztAJfXQeOquLcdtG
 wG1BQfzcmdph243e+A7TZTGCBmI0fgTnbrCCLHMixIgHfcSWPme9p+HDIdAoEP+42+5qYFpjwRG
 l6I4GheHeJOaCbzId570+5ue0+SEIhKo8uWYkECtXDkIy/gLrpCz2COEoNkTPkHTQI2CFzJV6DZ
 CUqFE3aMkQ8CnAEwdEwQ/DImD31g4t/kLCd5ZJ4TcuR/c4g9yfHdprJa8b9ZL1my1oks0Ph/ErC
 AodqOeIkT+Cyb/PL+L3HPUGX9fPMdqjXht3f9S9l9J+VTUnqqaJOaiNcp7U7XskJloAi8w==
X-Received: by 2002:a05:7301:42a:b0:387:1643:3897 with SMTP id
 5a478bee46e88-3871643391dmr424695eec.21.1796027667072; 
 Mon, 30 Nov 2026 00:34:27 -0800 (PST)
Received: from kasm.home.stillhq.com (87.121.72.133.v4.dyn.launtel.au.
 [87.121.72.133]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385d2b93dd9sm109468819eec.24.2026.11.30.00.34.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:34:26 -0800 (PST)
From: Michael Still <mikal@stillhq.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 javierm@redhat.com, zack.rusin@broadcom.com,
 Michael Still <mikal@stillhq.com>
Subject: [PATCH] drm/atomic-state-helper: Clear ignore_damage_clips on state
 duplication
Date: Mon, 30 Nov 2026 19:34:06 +1100
Message-ID: <20261130083406.3214314-1-mikal@stillhq.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__drm_atomic_helper_plane_duplicate_state() clears the plane state
fields that describe one commit only, such as fb_damage_clips, but not
ignore_damage_clips, which was added beside it as another per-commit
hint. Once a driver sets the flag, every state later duplicated from
that one inherits it.

vmwgfx, and virtio-gpu in stable kernels, set it only when the plane's
framebuffer changes, which on most systems is first the initial
modeset. From then on every commit ignores its damage clips and
drm_atomic_helper_damage_iter_init() reports the whole plane as
damaged. On virtio-gpu that makes every DRM_IOCTL_MODE_DIRTYFB on a
dumb buffer a full-plane transfer and RESOURCE_FLUSH: a client dirtying
a 480x360 region of a 1280x800 buffer each frame has QEMU flush
1280x800 every time.

Clear it on duplication, like the other per-commit fields, so it
applies only to the commit whose atomic_check set it. Every current
user assigns it on each check where it should apply, so none relies on
it persisting. Document that in the kernel-doc for the field.

virtio-gpu has recomputed the flag itself since v7.4, but vmwgfx has
not been fixed anywhere and no stable branch has taken the virtio-gpu
change, so the helper is the one place that covers vmwgfx, every stable
branch and the next user of the flag at once.

Fixes: 35ed38d58257 ("drm: Allow drivers to indicate the damage helpers to ignore damage clips")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Michael Still <mikal@stillhq.com>
---
Notes:

Based on drm-misc-next (479e381e77dc). It also applies cleanly, with no
fuzz, to drm-misc-fixes (1c986bc5918c), mainline (4dce97c6c265, v7.4-rc4+)
and stable v6.12.119. Built on drm-misc-next with allmodconfig on x86-64:
drivers/gpu/drm/ builds without a new warning, and scripts/kernel-doc
reports none for include/drm/drm_plane.h.

Tested on virtio-gpu with a Debian 6.12.101 guest kernel whose
virtgpu_plane.c still sets the flag only on fb change: rebuilding
drm_kms_helper.ko with this change and leaving virtio-gpu.ko stock,
a static test program drawing into a 1280x800 dumb buffer and calling
DRM_IOCTL_MODE_DIRTYFB on a 480x360 region at 30 fps (plus an 80x28
region once a second) gives these QEMU virtio_gpu_cmd_res_flush traces
over ~12 seconds:

  unpatched: 380 flushes, all 1280x800+0+0
  patched:   381 flushes, 362 x 480x360+437+241, 13 x 80x28+24+740,
             5 x 1280x800+0+0 (modeset and initial full dirty),
             1 x 8x16

That measurement would show no difference on v7.4 or later, where
virtio-gpu recomputes the flag itself; it still holds for every stable
branch that has the flag, all of which carry the conditional
assignment: 6.6.y (where 35ed38d58257 arrived in v6.6.15, hence v6.6+
above), 6.12.y, 6.18.y, 7.2.y and 7.3.y, checked on 2026-11-28. 6.1.y
and older predate the flag. vmwgfx was build-tested only.

a9cc9905ddb7 ("drm/virtio: Recalculate ignore_damage_clips on every
update") fixed this for virtio-gpu alone, in v7.4. It has no Fixes: or
stable tag and depends on 730f8554f35c, so no stable kernel carries it
and every stable branch with the flag still has it sticky. vmwgfx has
not been fixed anywhere. The other setters of the flag are unaffected
either way: gud sets it from a per-device flag on every check, and the
drm/ms91xx driver currently on the list assigns it unconditionally. The
alternative to this patch is the same "flag = condition" change in
vmwgfx_kms.c, but that leaves the next user of the flag open to the same
mistake, and still asks stable for the two virtio-gpu commits rather
than one line.

Per Documentation/process/generated-content.rst: this change and the
first draft of this changelog were written with Claude Code (Anthropic's
Claude Opus models), asked to find why virtio-gpu guests report
full-plane damage for small DIRTYFB regions and to fix it in the DRM
core. It also built and ran the virtio-gpu test rig quoted above. I
reviewed the change and the measurement and am responsible for both.

 drivers/gpu/drm/drm_atomic_state_helper.c | 1 +
 include/drm/drm_plane.h                   | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic_state_helper.c b/drivers/gpu/drm/drm_atomic_state_helper.c
index 406157a3660f..fa92eb93cc60 100644
--- a/drivers/gpu/drm/drm_atomic_state_helper.c
+++ b/drivers/gpu/drm/drm_atomic_state_helper.c
@@ -330,6 +330,7 @@ void __drm_atomic_helper_plane_duplicate_state(struct drm_plane *plane,
 	state->fence = NULL;
 	state->commit = NULL;
 	state->fb_damage_clips = NULL;
+	state->ignore_damage_clips = false;
 	state->color_mgmt_changed = false;
 }
 EXPORT_SYMBOL(__drm_atomic_helper_plane_duplicate_state);
diff --git a/include/drm/drm_plane.h b/include/drm/drm_plane.h
index 410d7b02b77a..431535dc108c 100644
--- a/include/drm/drm_plane.h
+++ b/include/drm/drm_plane.h
@@ -203,6 +203,10 @@ struct drm_plane_state {
 	 *
 	 * Set by drivers to indicate the drm_atomic_helper_damage_iter_init()
 	 * helper that the @fb_damage_clips blob property should be ignored.
+	 * Like @fb_damage_clips, this only applies to the commit it is set
+	 * in: __drm_atomic_helper_plane_duplicate_state() clears it, so
+	 * drivers must set it again in each &drm_plane_helper_funcs.atomic_check
+	 * where damage clips should be ignored.
 	 *
 	 * See :ref:`damage_tracking_properties` for more information.
 	 */
-- 
2.47.3

