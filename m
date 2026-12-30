Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C77B60A2601
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfTs+U1S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BFAD10EFC9;
	Wed, 30 Dec 2026 21:26:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AF6E10E185
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:26:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BBD4643C01;
 Wed, 30 Dec 2026 21:26:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7791F000DB;
 Wed, 30 Dec 2026 21:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798666004;
 bh=ZpOMEjMWHrU8m6+6IE3cK/Do7lJTW/ND9uJZXX+mcq0=;
 h=From:Subject:Date:To:Cc;
 b=GfTs+U1SMDohnU6UruEddG2Bm6VcIKjP5RCa2db3WIK0xlve72Z0Nx7maELDI/qDc
 hb3T2f2rz6IgxKvBpqS1OVL+V7t+HI0ka+GdL+4iJmg6Kb23YoNV2Ajj7qd39eJfRr
 x/8NUZpGcU1Xrvj9GulVmqZPtyspMQ+RQRcjdZ+eDNLRcopMgrlOG/SI+rLY8hRl3M
 nkn0XJJ4M601EFjyI5XrJVQOG+3QJ1IjJ8DJ8o5hc6xRyjWKo/YAtm2jkkn6QGVP7j
 KNKouoz0m7bYGuZDgLv2jamhsBgf/THivJqTGb2Qc3c+B1lQ1tLMPcdtNsJ6vyqOtU
 EzHGWJYtsjbWw==
From: "Rob Herring (Arm)" <robh@kernel.org>
Subject: [PATCH v6 00/20] accel: ethosu: Cmd stream validation fixes
Date: Wed, 30 Dec 2026 15:26:11 -0600
Message-Id: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTU7DMBAF4KtUXmM0Hv+z4h6IhZtMGrcoQXYag
 arcHbtIlCbq8mnmezMXlilFyuxld2GJ5pjjOJRgnnas6cNwIB7bkhkCGnBoOU39mM+8i1+UOZF
 20hnyAMAK+Ux0HRTx9v6b83l/pGaqHXWjj3ka0/f13izq3oPqWXDgUpnOU3DWi+b1RGmgj+cxH
 VjtnvGmPaiVxqqtsVY6q01QGy3/a7fSsmjloSMUGp3pNlr9aQHoV1pVHQJqQtTW0UbrmxYIK62
 L1tgq7UPT7t3958uy/ADJ65sLswEAAA==
X-Change-ID: 20260827-ethosu-fixes-ee58386e9000
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>, 
 Frank Li <Frank.Li@nxp.com>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 sashiko-bot@kernel.org
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The series was getting a bit long, so I split out the cmd stream 
validation fixes from the error path, close/unbind, lifetime, etc. 
fixes. It's a mixture of AI reported issues, different solutions to 
other posted issues and fixes[1] and my own fixes. It also adds U85 OFM 
transpose, resize and IFM upscaling support.

The series adds rejecting OFM transpose in cmd stream, but then a later
patch adds support for it. I did this so the rejection can be
backported, but maybe supporting OFM transpose is small enough that it
should just be backported too?

Rob

[1] https://lore.kernel.org/all/20260717061145.1478139-1-zhaoguohan@kylinos.cn

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
---
Changes in v6:
- New patch for handling U85 OFM storage mode none
- Require IFM upscaling mode to be none for elementwise operations on 
  U65 and U85, including operations that skip the IFM read.
- For resize, use OFM_DEPTH_M1 for input channel bounds and allow resize
  commands to omit IFM_DEPTH_M1.
- Require IFM_DEPTH_M1 only for regular convolution and REDUCE_SUM 
  pooling. Use OFM_DEPTH_M1 for depthwise convolution and other
  pooling modes that read IFM. Elementwise bounds already use the
  output depth and broadcast flags.
- Link to v5: https://patch.msgid.link/20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org

Changes in v5:
- Drop all but cmd stream validation patches
- IFM upscaling also supported on U65
- Fix U85 shared DMA stride mode and mixed contiguous/strided U65 DMA.
  Ignore stale bounds for inactive weight and scale streams.
- Correct resize bounds for signed offsets and programmed input sizes.
- New patch to reject U85 IFM broadcasting on U65
- Fixes for handling multiple weight streams and U85 fast weights mode
- Handle accumulator size mismatch with IFM2 size and ensure ACC_FORMAT 
  is set.
- Drop "accel: ethosu: Account for kernel dilation in IFM size" which 
  wasn't correct.
- Link to v4: https://patch.msgid.link/20261029-ethosu-fixes-v4-0-4aa25e22578e@kernel.org

Changes in v4:
- More patches added for existing issues raised by Sashiko in v3 and
  local runs
- Combined the 2 patches for unknown cmds and unhandled parameters into
  one patch
- Link to v3: https://patch.msgid.link/20260908-ethosu-fixes-v3-0-490fe215286f@kernel.org

Changes in v3:
- Address Sashiko comments
- Another runtime-PM fix for driver remove()
- Add a fix for NHCWB16 bounds calculation
- Link to v2: https://patch.msgid.link/20260904-ethosu-fixes-v2-0-3767738756a4@kernel.org

Changes in v2:
- Dropped first 5 patches which are already applied
- Patches 11-17 and 19 are new patches with more cmd stream validation
- Add fix to diable clocks on PM setup failure
- Rework the runtime-PM to suspend after initialization and before
  drm_dev_register(). This simplifies the error clean-up in probe.
- Handle quiescing jobs before scheduler teardown
- Rework the cmd stream register initialization tracking to use a bitmap
  of registers instead of relying on initial state values.
- Handle U85 DMA 2D/3D modes correctly
- Link to v1: https://patch.msgid.link/20260827-ethosu-fixes-v1-0-346f9ea8791c@kernel.org

---
Rob Herring (Arm) (20):
      accel: ethosu: Prevent command stream export
      accel: ethosu: Move DMA mode to src/dst struct
      accel: ethosu: Track command stream register setup
      accel: ethosu: Factor buffer bounds checks
      accel: ethosu: Fix NHCWB16 bounds calculation
      accel: ethosu: Validate secondary streams
      accel: ethosu: Reject unsupported commands and params
      accel: ethosu: Validate all feature map tiles
      accel: ethosu: Account for feature map element size
      accel: ethosu: Validate convolution parameter
      accel: ethosu: Validate accumulator input
      accel: ethosu: Restrict dynamic IFM2 weights
      accel: ethosu: Split U65 and U85 DMA length validation
      accel: ethosu: Validate OFM transpose
      accel: ethosu: Validate resize operations
      accel: ethosu: Ensure cmd stream is multiple of 4 bytes
      accel: ethosu: Require active weight streams setup
      accel: ethosu: Support IFM upscaling
      accel: ethosu: Reject IFM broadcast on U65
      accel: ethosu: Support U85 OFM storage mode none

 drivers/accel/ethosu/ethosu_device.h |   32 ++
 drivers/accel/ethosu/ethosu_gem.c    | 1046 +++++++++++++++++++++++++++++++---
 2 files changed, 993 insertions(+), 85 deletions(-)
---
base-commit: 6e8dbddc4acb64890f71dc7db75e7c9dfa597b0b
change-id: 20260827-ethosu-fixes-ee58386e9000

Best regards,
--  
Rob Herring (Arm) <robh@kernel.org>

