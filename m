Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93904606A33A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kke8jckz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F420F10E515;
	Tue, 22 Dec 2026 14:58:16 +0000 (UTC)
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com
 [209.85.219.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B550D10E350
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:58:10 +0000 (UTC)
Received: by mail-qv1-f47.google.com with SMTP id
 6a1803df08f44-924a08243a5so4916406d6.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797951490; x=1798556290; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/Y9YqPe42at5Di7ILBMiN3HABJ4aITkXfHVD8sOi5Rc=;
 b=Kke8jckzNFczn1ksjrwg/QcvBnHeg5KpkeOY5HqcpPWHrt++kDvNivuILVrijRYEG4
 78uNRQKdB/GZJSV+MDhx/27JDKFkctGVqjVOS91zzMKLBDL/pYA44TmudLgG7rbf2U1J
 T1z3L7wPH7NO9ZMfCnYhB/++LUhQsVgBanbQFsLflDjtsOsaV8rKISOzoupvw+ZnzFKD
 nrHSuyhTl565o0PUfUeuebPOI2r6KruN+zYbGLbez+U/qltEU005sNCDd98tu4+8W5Ua
 ue9vrnnymQQx/cwryuyr7trSYparrZfzwcy3GCtnaw2GSZSyiV8GiUd9FdyRJlMx16LS
 9Cpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951490; x=1798556290;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/Y9YqPe42at5Di7ILBMiN3HABJ4aITkXfHVD8sOi5Rc=;
 b=GUXUxPjMuvDniIP61piX0LrSAXsCBkxkNBo4lPXjHvzqBPK16ntAiPJGQD/sIB9RXJ
 dxYVdzb7DvVQNVj8JmARVCr5WWp2zLSzI7rkohlBnERy4i/Aooqn9OVcPwBhGeE+7xIM
 2fVSbb3Svoe8VriEsdB37ymYseohrg4xKdeOnjNLCZabz2Ag8ln94+JB7lypEVkG2qNJ
 0pARQLAG1eLWSsKMMvmmJYVEzd26/obmFS9k/CUJE6hufoHJJZVIxz5W9+JTGYWw6t7H
 BtcrbrjVkd2cO134qvGQjuYHUbAgNrq0qJWwsI4diRZPHuWf/a+dpV2CytWro3/gMxqv
 Cx6w==
X-Forwarded-Encrypted: i=1;
 AL+hErFVWeBnbh0f4EuxrM2uGU2VrSWeEVCNTSm6fUkKuAuz3TSDNGErzQy8W5ufPeoW9vBZS73ahthquJQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJ+FUTqn6FngAzelNUx0pGbvhnR/l4B/tZ70jvla+D0nasKN95
 WUzaB/jTtbQee9Uk2jcuWPXTVDofujsQ1Xtc2tPCnkriX4vRrBD49rUOT29JOVqqm2M=
X-Gm-Gg: AZFdTZdiLIDf1LVJEQerBYgZfewe9b5AjO8R7rXFkHSVz+b1zlSu8Ap1Y/2ApUd3myg
 4+azLJ78PIqAgVrA4rSwUhlsw+kO075xpXWmkOmHzbKYuIENNrgPi5ZyHs1yMJaDTgFkSDnpUSi
 ixJ1twpNZEmeXbx6NkXtW9lr6gXgZos9uNBSz6odjsHcFXqt463ih2T1QiXYB6lxv44frKkvJYW
 YFZvZOoprqdzHAKJlayHwaavaZ8dbMDuP9zGuTSrxXxY6FWh/iWJ5iKCeNoXYnWplrbPxwizCcz
 8GWpl1kJBg1dXQ1qJUecFHSS/wIqDdxg7gDHblwDLJIud913CmuxtN7kESf/g/eWdZw3fjvPT8B
 d6cxzc43brAF0Z6K5sWjwexHITZWIW3HpU7DSQgCCOb/F+ISRcr5VTCrPs/r8O/ssDksdLXH2tX
 LK/C5Fh8a04GD5ijHY2mujbJNCE1o5+NbtP7IviAfBFXjCK5x6RCrUqgQavM0b7oXChIU7KHAOS
 V1RDQskeku/EwGx8Y7oawyhsIRakhhJXxeVWSiTRpWEFPKl6eE6nlbH1/Fj8dNhl3BJS4fwfRhf
 UA/5SXoSdPeQjrz6NK1t1pTNsyLiCzuJvzkk+MmZgLw0L77xmWRVpSAz9ieqXo90kvOC2/vMQ4G
 JHx4Ocjr6ZLckOjd9mQ0tc/LBaaZm
X-Received: by 2002:a05:6214:310c:b0:924:83bd:911c with SMTP id
 6a1803df08f44-9249fe47c97mr45735076d6.26.1797951489468; 
 Tue, 22 Dec 2026 06:58:09 -0800 (PST)
Received: from holowork.tail3176d.ts.net ([71.104.86.121])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef4244asm83032346d6.41.2026.12.22.06.58.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:58:08 -0800 (PST)
From: Fabio Piparo <holofermes@gmail.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Amit Barzilai <amit.barzilai22@gmail.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Fabio Piparo <holofermes@gmail.com>
Subject: [PATCH v2 0/2] drm/ssd130x: Make the SSD1322 work
Date: Tue, 22 Dec 2026 09:54:58 -0500
Message-ID: <20261222145500.513462-1-holofermes@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SSD1322 has been in the ssd130x match tables since the ssd132x
family was added, but that family was brought up on an SSD1327. The two
controllers share the 4-bit grayscale pixel format and many opcodes,
while the SSD1322 sends command parameters on the data path and differs
in several opcodes, column width, nibble order, and Write RAM handling.

This series keeps the SSD1322 in SSD132X_FAMILY: patch 1 moves .init
and .set_contrast onto struct ssd130x_deviceinfo and collapses the
per-family encoder enable and backlight update paths, and patch 2
parameterizes the shared ssd132x path and wires SSD1322_ID to its init
and contrast helpers.

Changes since v1 [1]:

  - Drop the DT binding patch and keep the SSD1322 clock defaults in
    device_info (per Krzysztof and Javier).
  - Keep SSD1322_ID in SSD132X_FAMILY instead of adding SSD1322_FAMILY,
    using the .init/.set_contrast prep patch, device_info fields, and
    the shared ssd132x plane disable and clear helpers (per Javier).
  - Drop Assisted-by trailers (per Javier).
  - Rebase onto current drm-misc-next (per Javier).

Testing:

  - ZJY 3.12" 256x64 SSD1322 module on 4-wire SPI (mode 3) at 10 MHz,
    Raspberry Pi 5, Raspberry Pi rpi-7.3.y kernel (7.3.0-v8-16k+) with
    the ssd130x modules built from these two patches on drm-misc-next
    commit 21803a577cc6 plus 3dcb0564c509.
  - Without the series, a modeset and a full white frame leave the
    panel dark. With it, the SPI wire trace matches the init sequence
    and default clock (0xb3 0x91), and the panel lights uniformly white.
  - A KMS client at 146 fps matches its rendered frames on the glass.
  - Backlight brightness 0, 64, 127, and 255 work as expected.
  - Not tested on SSD1325, SSD1327, or I2C hardware here; compile-tested
    on x86_64 allmodconfig and arm64.

[1] https://lists.freedesktop.org/archives/dri-devel/2026-October/609186.html

Thanks,
Fabio/

Fabio Piparo (2):
  drm/ssd130x: Move init and set_contrast callbacks to
    ssd130x_deviceinfo
  drm/ssd130x: Parameterize ssd132x family and fix SSD1322 support

 drivers/gpu/drm/solomon/ssd130x.c | 484 +++++++++++++++---------------
 drivers/gpu/drm/solomon/ssd130x.h |  14 +
 2 files changed, 261 insertions(+), 237 deletions(-)


base-commit: 69c77d089100a3016a24a3c58e3ec6accc5f5ba1
-- 
2.53.0

