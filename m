Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1D6606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=Hboxx3fW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E35810E6E3;
	Sun, 20 Dec 2026 11:04:12 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B4AD10E123
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:46:41 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id D4C0A2802802;
 Fri, 18 Dec 2026 16:46:29 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Fri, 18 Dec 2026 16:46:28 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id DA7FC5C5E39; Fri, 18 Dec 2026 19:46:22 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1797641182;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding;
 bh=a9n7smVb4+E4PTIkP796690CYxzPM1JpMhkSRtYvY2Q=;
 b=Hboxx3fWMvy24WmkEZ6Et+XSlLt95FTn/V4byGg0v4salhSZRgTeUnHB3KRHPFAT2kSsAB
 UEDeOyD8Ov3pGv+6YrrBwqqcZywVpf4HfBMoE9j89z502QH/zgaoEw0bPnsBj0WJVAu96W
 YDB5bG+WYQP27xgfPs1Tx5TEf7vS6JptasFqqtoPr8L4PzGxKmdi8Q5oRczPAmWbwIPMQP
 Da6hAwrx1DGhUXQWyhNRRciZ0pRxYMvwyZrranzJC/d/iQYTLZiR4mc/j0B2jRC9ktiB1R
 cqHQmRkG8XyOfODE863kfQGbcV+kf5dL/+XlVB0hqc6AXGpdE8z6DDjCcp2T4fxCO4NX+G
 z2NQbBzhdEsMohRj1vv4tT7Ha7dbREw7Z0Dz2P/n5R4hjUbW5qYPwGCYGfbLMVrkIdBC7a
 50wZvK5kNScIpGr9xfzo89TmTcvCgI7vBuc00dKCFnyvkDvfbOQFTUa6gmxJRGxfl5b6YJ
 G6RLqNQGq08muHsvcWKvafI6k9yo4ZTAPC7deyM3qucTLOle1JvFBe0pxAepfU7MKyj7f6
 zRbWkez6il/sAWoOxDP+VWe05/zQmy0rIfm+C3Csuaq0rGilH/8voNlHEaiy4Rv46Poov2
 szZMi4yrfpygIiCZQPr7grfdKvFrh9F4uXCxERMWWhWiqIR40LPxg=
From: Craig Andrews <candrews@integralblue.com>
To: dri-devel@lists.freedesktop.org
Cc: Craig Andrews <candrews@integralblue.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: drm/fbdev: lastclose restore re-lights a blanked fbcon console
 (triggered by render-node-only clients)
Date: Fri, 18 Dec 2026 19:46:21 -0500
Message-ID: <20261219004622.269963-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1b787c.6b25d3e4.35d73.0
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On a headless machine whose monitors only show the fbcon text console, the
console's blanking does not stick: whenever the last open file on the DRM
device is closed, drm_lastclose() restores the fbdev mode with every CRTC
active, even though fbcon has the displays blanked. The console still
believes it is blanked, so its blank timer never runs again and the displays
stay lit until there is keyboard input. On this system that keeps the GPU's
memory clock pinned high and costs about 21 W at the wall, continuously.

The close that triggers it usually comes from a render-node-only client
that never touches modesetting. Here the most frequent trigger was a GPU
monitoring tool: llama-swap's performance monitor runs
`rocm-smi ... --csv` every 5 seconds, and each run opens renderD128, issues
a few AMDGPU_INFO ioctls and exits. Whenever no other DRM file was open,
every one of those exits relit the displays. Vulkan compute jobs and VA-API
transcodes do the same when they exit.


Environment
-----------
- Kernel: 7.3.9 (Gentoo),
  CONFIG_DRM_FBDEV_EMULATION=y, CONFIG_FRAMEBUFFER_CONSOLE=y
- GPU: AMD Radeon RX 580 (Polaris10, DCE 11.2), amdgpu with DC
- Displays: LG FHD on DP (1920x1080) and Dell U2412M on HDMI (1920x1200),
  fbcon only (no compositor, no X)
- Kernel command line includes consoleblank=300
- Render-node users: llama.cpp / stable-diffusion.cpp via Vulkan (RADV),
  Jellyfin VA-API transcodes


Steps to reproduce
------------------
1. Make sure nothing has the DRM device open
   (/sys/kernel/debug/dri/0/clients is empty).
2. Blank the console, either by waiting for consoleblank or with
       echo 4 > /sys/class/graphics/fb0/blank
   The displays turn off (connector dpms = Off, crtc active=0).
3. Open and close the render node from any process, for example
   `rocm-smi --showproductname`, or a Vulkan program that starts and exits.

Expected: the displays stay blanked.
Actual: both CRTCs are re-enabled with the fbdev framebuffer and the displays
turn on. They stay on, because fbcon still considers itself blanked and does
not blank again.

Observed with drm.debug=0x117: with no other DRM clients, each 5-second
rocm-smi run (open of minor 128, DRM_IOCTL_VERSION, AMDGPU_INFO, close) was
followed by a "drm_client_dev_restore: fbdev: ret=0" and a commit that
re-enabled both CRTCs, repeating for as long as the poller ran:

  [drm:drm_open_helper] comm="rocm-smi", pid=169490, minor=128
  [drm:drm_ioctl] comm="rocm-smi" pid=169490, dev=0xe280, auth=0, DRM_IOCTL_VERSION
  [drm:drm_ioctl] comm="rocm-smi" pid=169490, dev=0xe280, auth=0, AMDGPU_INFO
  ...
  [drm:drm_client_dev_restore] fbdev: ret=0

While some other process holds any DRM file open, step 3 has no effect. As a
workaround, a service that keeps /dev/dri/renderD128 open permanently
(`sleep infinity </dev/dri/renderD128`) makes blanking stick.


drm.debug=0x116 excerpt (a Vulkan stable-diffusion.cpp server starting, the
same pattern with a different render-node client)
----------------------------------------------------------------------
19:00:05.472541 [drm:drm_atomic_helper_check_modeset] [CRTC:85:crtc-0] active changed
19:00:05.472620 [drm:drm_atomic_helper_check_modeset] [CRTC:91:crtc-1] active changed
19:00:05.473089 [drm:drm_atomic_helper_check_modeset] [CRTC:85:crtc-0] needs all connectors, enable: y, active: y
19:00:05.473311 [drm:drm_atomic_helper_check_modeset] [CRTC:91:crtc-1] needs all connectors, enable: y, active: y
19:00:05.474366 [drm:dm_update_crtc_state [amdgpu]] Enabling DRM crtc: 85
19:00:05.474658 [drm:dm_update_crtc_state [amdgpu]] Enabling DRM crtc: 91
19:00:05.475284 [drm:dc_commit_streams [amdgpu]] dc_commit_streams: 2 streams
19:00:05.500360 [drm:dc_commit_streams [amdgpu]] dc_commit_streams Finished.
19:00:05.513938 [drm:drm_client_dev_restore [drm]] fbdev: ret=0
19:00:05.547277 [drm:drm_client_dev_restore [drm]] fbdev: ret=0

No hotplug uevents occurred, no input devices other than the ACPI power
buttons are present, and no process had card0 open (checked by scanning
/proc/*/fd as root) when the displays came back on.


Analysis (v7.3.9 sources)
-------------------------
1. dev->open_count is shared by all minors. drm_open() increments it for
   render-node opens too (drivers/gpu/drm/drm_file.c:383), and drm_release()
   calls drm_lastclose() -> drm_client_dev_restore(dev, false) when it drops
   to zero (drm_file.c:408, :440). So a client that only ever opened
   renderD128 causes an fbdev restore when it exits, even though it cannot
   have changed the display configuration.

2. The restore ignores the fbdev blank state.
   __drm_fb_helper_restore_fbdev_mode_unlocked() ends up in
   drm_client_modeset_commit_locked(), which calls
   drm_client_modeset_commit_atomic(client, true, false), always with
   active = true (drivers/gpu/drm/drm_client_modeset.c:1207). fb_info->blank
   (include/linux/fb.h:464) is not consulted, so a console blanked through
   fb_blank() / drm_fb_helper_blank() is unblanked behind fbcon's back.

Point 2 looks like the actual bug: a restore should not undo a blank that
fbcon requested, or it should at least resynchronize fbcon's state. Point 1
is what makes it frequent: on a machine with GPU compute workloads, the last
render-node client closing is a routine event.


Proposed fix
------------
I'm sending a patch in reply to this message: "drm/fb-helper: Don't unblank
the fbdev console on lastclose restore". In the non-forced restore path it
reads info->blank and, when the fbdev is blanked, restores the configuration
with the CRTCs inactive (atomic) or restores and then applies the matching
DPMS mode (legacy). Forced restores (SysRq, drm_fb_helper_set_par()) are
unchanged.

A separate question is whether render-node-only clients should trigger the
lastclose restore at all, since they can't have changed the display
configuration. I have left that alone: dev->open_count also gates
vga_switcheroo (amdgpu, radeon and nouveau check open_count == 0 in their
can_switch callbacks, and drm_lastclose() runs the delayed switch), and for
that purpose render clients must count. Excluding them would need a separate
primary-only counter just for the fbdev restore. With the patch applied, a
restore triggered by a render client is harmless anyway: a blanked console
stays blanked, and an unblanked one gets its existing configuration
committed again.

I'm happy to test further patches on this hardware.

Thanks,
Craig Andrews
