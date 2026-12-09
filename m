Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A13C606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3+rxKJx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9924A10E31C;
	Wed,  9 Dec 2026 04:02:33 +0000 (UTC)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EF5810E436
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 04:02:27 +0000 (UTC)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso312909a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 20:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796788946; x=1797393746; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=r27CcUqwAfSA6cfF8pKwhXq4GwKVkYqqqocaMmf5zdA=;
 b=h3+rxKJx1tIUfgoWg41DrRGWZaBOmbpPHn6EBQwK84qHqm71YCXipjuWRTzCZxWl4B
 f0J9XJaz/A2D6XVitFPKBkZSv8vBRB/iNykQpsFtzIhoEmlNxDgbYwK0g4PMqEm9wtU5
 /CP6W+ZkhzOmjf6kgWMeXvWX2rDJmr8eL19Tbp8i1+yzCXVzp/5+fBaCvZHSXOyOyaOW
 e81uF2onSZ9UDAtJWGvC7Zcnv4AoSiiFpnTf4r4FW66Aa1Ok7RXzhTSq9cVIAfe46B7R
 se2GMmXFRmnd3FLoXTITTeB6MIyO9h0HOe9gMUXg9IUzBydu83YqqLqb69qgxuvgXNYj
 NGHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796788946; x=1797393746;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r27CcUqwAfSA6cfF8pKwhXq4GwKVkYqqqocaMmf5zdA=;
 b=JIqVVAJikguz9W68U1t7B52HlHSGiA/jtbdckNOfGRVLzQUI8Cu7WITQo5z+ku+RGI
 sB3QITMKFLmHe2jB47Q57iu15VNOkf/H06PoudCGNNKGDCaLyAsc0jPQyM8Al5dU2yu3
 m/Ld26dJ65mCtZxdJf9c+585LUdAmEvw+M8ccx6Wkn9nhIORFby2177v8CZqNrdwdTPG
 j1LWJBjsVUfwvq340ZU4RijexTtb348tzAHj8NjJ51IKD5uzLeJXb6GZaQ9MxA0aEJbl
 AVXUcHH1qSkR58ovRlcwZO9pW5kbYGemvyO8hvZX5hYXH+yj941fY1u9e82/JlqYz1b6
 MhFw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhEpMFbW0I6vAo7bgBPUwoPI7S8cF4Q5lcIp+0txxxQsgVDsOfZF21iZKhd2e/2/45sxQumM/oNys=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAgvnWp1QEPbQ14edVbiY8dYEndgJ4yOs9dj71Brd5y29WRBC2
 y9aR3+uj+EVORh3/jZAQz5DOed60s/RfAXsw2ti/D8CYEIPEFHittD+J
X-Gm-Gg: AZFdTZd0tjo+4dmko7qxAjZ6RZY7ub5xSsO04UFdK4D4Pua/k9c7VIVz5PbSw3FOZjO
 8PR+ZK+yF5AFGEVnzQ/wmUVwB3esfbWiV0aOVc06Jio/WV0uw73neBRQebowpy20Jl7uNk5DAi6
 +O83Q7vDgQdBudlbCym5rLT36aM3acaA+Vh2Q/4Rs2EnuBFNrdTeeK3QxH6f/NaEPEEbzSFAwWY
 uaYWEQkBedarorXf8U2DNh7W+pFRZbvlAqASno2KdXKpmS7xeLgm0w4Vblz1qI6gOzHt9f30nL1
 o2jCcnPNTuDXbr6KpieO/+iEWfaRPsw2N3fHYHmaX11rCnZou6vHbqeI3PK3VfGvAd0PLgEJbPH
 2irTgNAiBls9t+ed2zTfbTvqgDtOg/m6jfWJDQnPUoQUbBPp6lmAguvqtxvcOns6Wegei5O9opF
 XJxlH1/ynXwuXi1QffG6bQGzs8XuwbJ9G4r0/Za3iEI1h0r42Db7SVuPRA1tKrGcvuxwSni1mFG
 kRg/wBYlAI9YboCYx01UNXaPfQzo9AWB2f86Jux02iaeQy/8bL72qlc1aznKqlbMGbmFlUwMJYa
 jdi9nl3quQF3oT/hLqXGEkrTvu52p9Bn4P0jOLGuixkm4NWrA1Bz2WKLtaeQi3RJ74FE0yEILid
 9VZ6kdHbX8Ls0CMHcHxAXKJeiQDMFyqADZ5/4htZZ+mbgOUfzhEIsuKvhUoQyjpbNr9imPvPoU0
 tbuw==
X-Received: by 2002:a17:90b:5346:b0:3b5:a3:442a with SMTP id
 98e67ed59e1d1-3b86f3c4a6emr1868022a91.40.1796788946180; 
 Tue, 08 Dec 2026 20:02:26 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884cd9fedsm78063a91.16.2026.12.08.20.02.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 20:02:25 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mario Limonciello <mario.limonciello@amd.com>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH 0/2] drm/amdgpu: fix the S3 suspend abort reset on soc15 dGPUs
Date: Tue,  8 Dec 2026 20:01:56 -0800
Message-ID: <20261209040158.12894-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the S3 suspend abort reset was enabled for dGPUs, an aborted
suspend or a pm_test suspend leaves a Radeon VII (Vega 20) with a white
screen on every output and dead HDMI/DP audio. The reset undoes the
vbios init, which nothing redoes, and it clears the config space of the
HD audio function after the PCI core restored it.

Tested on a Radeon VII with 7.3.8 and

  echo devices > /sys/power/pm_test; echo mem > /sys/power/state

Without the series the display is garbage and the audio controller
reads all ones; with it both work and the compositor keeps running.
On next-20261208 the series is build-tested only.

Two problems on this path remain open; I could not find their cause:

- After an abort before the noirq phase (pm_test=devices), UVD
  interrupts no longer reach the IH. Every UVD fence completes only
  through the fallback timer: the resume takes 4 s longer and VA-API
  H.264 decode of 30 frames takes 9.8 s instead of 0.13 s, until a
  reboot. UVD0 shows INT_OVERRUN in UVD_MASTINT_EN, and an amdgpu_iv
  trace has no entries from client 16. An abort after the noirq
  phase (pm_test=platform), whose noirq ASIC reset comes first,
  leaves UVD working. This happens with or without this series.

- After a pm_test=platform cycle, whose resume-time reset fails with
  "psp is not working correctly before mode1 reset!", the next
  pm_test=devices abort fails its MODE1 reset with -ETIME and the GPU
  does not resume.

soc21_common_resume() and soc24_common_resume() also reset the ASIC on
an aborted suspend without posting the card again, so they may have the
same problem. I have no hardware to check them.

The analysis, patches and messages were written with Claude Code
(Claude Opus 5.5); I reproduced and tested the fixes on hardware.

Rosen Penev (2):
  drm/amdgpu: post the card after the S3 suspend abort reset on soc15
  drm/amdgpu: restore the HD audio function after the S3 suspend abort
    reset

 drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
 drivers/gpu/drm/amd/amdgpu/soc15.c         | 36 +++++++++++++++++++++-
 3 files changed, 37 insertions(+), 2 deletions(-)

-- 
2.56.1

