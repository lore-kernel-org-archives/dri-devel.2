Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6827606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsaGvTO5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EECC10E68A;
	Thu,  3 Dec 2026 11:04:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AF8410E68A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 11:04:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 23CEE43900;
 Thu,  3 Dec 2026 11:04:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE0C1F00896;
 Thu,  3 Dec 2026 11:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796295847;
 bh=UPBoIxyUB9DtV8HjmjfVnB6mBjnCLqaB69mELumJ5V8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=AsaGvTO5Hd8eJ0QjaMEObgLZf6jW3yGcZA5N4FsEBglzZZoC6f6OALmQ85AmNBEKT
 iCxG23Jfv8eObKxd71THJWcQpdVcgk7Afx7PPbntbtujSZKrzHNv/hLDresOGQIo2b
 rOpN4FM0DPGxxe4hVbVhNTQurD5RW+0aerQOAXDjV2G+zbvHeHMTsU5jlHUQLR9qEz
 kZNXa+FDm1bnp6qyMGJ/lBufgaGoPJYLr16/QPjEuOmKjLpBmXLgJAK/joY7FGVL7v
 gQUH4KXECBtI0LJJCwa0SBqJX5MzzrVW90dUCQet4WJZ3krR8Pecnoke1PoNEw93bQ
 +4cn6hF0vBdgQ==
From: Maxime Ripard <mripard@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maxime Ripard <mripard@kernel.org>
Cc: Devarsh Thakkar <devarsht@ti.com>, dri-devel@lists.freedesktop.org,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Simona Vetter <simona.vetter@ffwll.ch>
Subject: Re: (subset) [PATCH v10 00/36] drm: Implement state readout support
Date: Thu,  3 Dec 2026 12:04:01 +0100
Message-ID: <179629583815.436636.14613411017130855476.b4-ty@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org>
References: <20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:52:42 +0100, Maxime Ripard wrote:
> Here's a series that implement what i915 calls "fastboot", ie,
> initializing the initial KMS state from the hardware state at boot, to
> skip the first modeset if the firmware already set up the display.
> 
> This series creates the infrastructure in KMS to create that state by
> relying on driver specific hooks. It also implements some infrastructure
> to check during non-blocking commits that the readout helpers work
> properly by reading out the state that was just committed and comparing
> it to what was supposed to be committed.
> 
> [...]

Applied to misc/kernel.git (drm-misc-next)

[01/36] drm/bridge-helper: Don't unlock the connection mutex after a backoff
        commit: 506f75361ad5db3eeda988093d48a0709f90c079
[02/36] drm/tests: hdmi-state-helper: Handle EDEADLK in the 420-only test
        commit: 764e502177ee7a296fd6818bf38486ab9bad4a96
[03/36] drm/tests: hdmi-state-helper: Handle EDEADLK in the color format test
        commit: d1c93df51855cdcb24173b62e2456adeda36dbce
[04/36] drm/atomic: Add drm_private_obj name
        commit: d65b85c4f8103d15d4fd4a4a02e5a087c84c7807
[05/36] drm/bridge: Switch print_state to use bridge name
        commit: fecbf2ce9687be366568167da0d0df319625820c
[19/36] drm/tests: kunit: Add a drm_printer helper
        commit: d9746a95d1431e11dda96066bfebf82045a75839

Thanks!
Maxime
