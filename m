Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFEB606A329
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKJtjQts
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74DBC10F281;
	Sun, 13 Dec 2026 21:40:45 +0000 (UTC)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4E0310EB59
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:40:38 +0000 (UTC)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so24736285ad.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 13:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797198038; x=1797802838; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2B8RRAEa6eI25U1pR6wsy4G7nrWKgimDw8V83Rbkt54=;
 b=jKJtjQtsH0Hx66jZHkPbFw+pnJWb2DZHmSVEYy5hNDROdyJ97RqJAzDgbyf14mgkKc
 /ZxhTClJ/BkzZ6blF9DgqykkUs0F6SiisjvPSuKdSub2vi6ONmAbHffMN0/qudrTeJwD
 AUByU9Srw82UrOaBi+h5KS18S/BT4mrdB/EMvU/m1SD6TgBE2ZqdxrNj1mqLxBY2aPnV
 LlJheZ/9gBjq8G4DyeqB/O7prn78/p1xM0XkJeCSG6A9PUE14wS7qtMqmBep5k7QVaoQ
 Nhh/8FIyVnR64xCY2ogVUxo+1xDmkcOGEDyCkPKiQwlOYKPk8SOjLsyVvK6T+9sWqIik
 mHOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797198038; x=1797802838;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2B8RRAEa6eI25U1pR6wsy4G7nrWKgimDw8V83Rbkt54=;
 b=zYJR91YkOYRwnP1o1qcw5FyfmH5FfrSeo2C3tCUyfAdsr+q6MqiPHKCFdUEqvAURre
 qYn5uTHh3pywyVtBvWu4xBbcphQWo6FhXKn70SPrr1Ot1LAm4V4cuNKw+SoS/gz9tUBo
 +JlD1F88RISzqb1EuFDw0lKJvJ4yH/1p7dFlrRV21sTti5gfZNCWGCkmadXvZDGUw6Zi
 +cv0y0KC/UYK5sE2F8QwD1dxODlbcoNw9OfgaDM+njf89lAsQXuePOYq3l6inLLz2szq
 gCatcBpcdOFERRaWqbE7cITe9sy4mYpBTxsqTB5qiPIF04BkJLfd/NCVBntZv1ZejvUH
 A9tQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFkM8hywYFJrhxghHGBIRMevcylj17+ByJo7fgxy7r8HU6GrtbZtm1lKMPDtuS09k4Lo9IGmMTbVJs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE05V82dgmu5wgm5eVtYN2xuTnqv2pptd7M8inG65m8zLTPcMTT
 teueSNpupcx9aMyz3eEJD+yPX1CZoq8YUHitthRYBjsZmdMdNArX1lI=
X-Gm-Gg: AZFdTZdqWhcS+/bfcQDYy1qQHk0oEZFUB6Xuh2Bylh4Yqloc9zIkT4HeG5w/PdSOKn3
 R8x7tshbzy2XveRZQ9LfQZl6o5rrJytaTcn//n1XEc4etlaPezuIMlqSmjDBqi2lr5OlPN0B0Iy
 iYr9a2B0y8gw2Z7BfH7FeXLDpn9XCNtZU1XliNUg20B9e6fx+kBvt/ViqMk2yOkqJ/bEAVYVUpy
 4+l+rZBo10A/nY38iLPCpPV9JRnD5dJAxafTZVkKPmoSrVa6Icj+iZEZC0Y64Br2fpV1aRo/3Nq
 byhf4s3R9H8b1EfbACZkemwaouv0d/8y1uYWlduQbvxrAkHA9d9PzWQdkT8UClmObSmhhZ+AKKe
 JqEXG1HqN35yqC9IwWFTJ94369ECTqTA7JscZ4hlhKlKztOqyhrKAkqrdF00cBfuwWiru7D5ufO
 lAYfGZ5C9VIKrwOLmsRuXQusmhGkIh5pbDc7tVrjsfobEhQ3G5uB1hDlpruOIEuR/wQidrI+Uk6
 OTaGz9L/j2rzh5xkEBRq/g0ITu0pC7CRPFVObFMB1Zl+HLSzJQdQNiPlHrgT0DWAlzec78rqlgt
 1NYYKJSpebQUKnemH3OvHyfe5IorUSyNv8+5TpkIE6dRGeVYjGYC3OmbknnsxYppb7oR
X-Received: by 2002:a17:902:d48e:b0:2ef:e28e:8f15 with SMTP id
 d9443c01a7336-2f4a9780defmr35943605ad.53.1797198038162; 
 Sun, 13 Dec 2026 13:40:38 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307aa49sm23245255ad.25.2026.12.13.13.40.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:40:36 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/msm/dpu: don't reuse an SSPP that another CRTC still
 scans out
Date: Sun, 13 Dec 2026 13:40:31 -0800
Message-ID: <20261213214033.1491655-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With virtual planes, an SSPP that one CRTC gives up can be programmed
for another CRTC while the first one still scans it out. On an ASUS
Zenbook A16 (Glymur, 120 Hz eDP panel, 60 Hz DP monitor) that causes
underruns and visible corruption when the mouse pointer moves from one
display to the other.

Patch 1 fixes this for separate commits, one per CRTC. That is the
pointer case. Patch 2 fixes it for a handover within one commit.

Nabige Aala posted a patch for this problem first [1], and the
atomic_commit_setup hook in patch 1 comes from it. This series covers
the two points that Sashiko raised there: a commit waits only if it
takes an SSPP that another CRTC gave up, so the displays keep their own
frame rates, and a handover within one commit is handled. My test
results for [1] are in that thread. If a v2 of [1] is the preferred way
forward, anything here is free to use in it, and I'm happy to test it.

Underruns on eDP / DP, from the encoder status in debugfs:

                                    no patch   patch 1   both
  pointer, Hyprland                  13 / 14    0 / 0    0 / 0
  pointer, niri                      13 / 0     0 / 0      -
  300 moves in one commit              -       26 / 0    0 / 0
  same, no other DMA SSPP free         -       34 / 11   0 / 0

For the pointer rows, I moved the mouse pointer back and forth between
the displays: about 50 to 60 times each way per run, 190 each way with
Hyprland and patch 1, and at least 40 each way with both patches.

vkmark (fifo) on both displays at once runs at 119 and 60 FPS without a
patch, with patch 1 and with both. In the last row's run with both
patches, one of 3358 DP frames was late (33 ms). That may come from
patch 2, which delays the new CRTC's flush there.

The compositors send one commit per output, so for the one-commit rows I
used a small KMS test program [2]. It drives both displays directly, and
each keeps flipping at its own refresh rate. I ran three of its modes:

  static         No plane moves. This is the control.
  combined       One nonblocking commit turns off a cursor plane on eDP
                 and turns on another one on DP. Other SSPPs are free,
                 so DP doesn't need the one that eDP gives up.
  combined-full  Like combined, but seven planes are on, which takes all
                 six DMA SSPPs and one VIG SSPP. Each commit turns off
                 three planes on eDP and turns on three on DP, so DP has
                 to take DMA SSPPs that eDP gives up.

The table shows runs of 300 moves from eDP (CRTC 0) to DP (CRTC 1), made
at varying points in the refresh cycles. After each move, separate
commits put the planes back. From reading the code, only a move from a
lower to a higher CRTC index can hand over an SSPP within one commit,
because the CRTCs are checked in index order. 50 moves the other way
gave no underruns, and neither did the control. I polled the counters in
debugfs during all runs. The counts vary a lot: an earlier run of 50
combined-full moves with patch 1 gave 2 underruns.

Limits: one laptop and one kernel version, v7.4-rc5 with out-of-tree
Glymur patches, including patches 1-3 of Dmitry's "drm/msm: fix SMMU
fault dumps" v5. One boot per kernel for the test program, and I haven't
run it without any patch. On msm-next, which this series is based on, it
is only compile-tested.

An AI coding assistant (Claude Code, Claude Opus 5.5) wrote both patches
and the test program, and helped run the tests and draft this text. The
results are from the hardware runs.

[1] https://lore.kernel.org/all/20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com/
[2] https://github.com/burk3/kms-plane-handover

Burke Cates (2):
  drm/msm/dpu: wait for an SSPP released by another CRTC
  drm/msm/dpu: handle SSPPs handed over within one commit

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c  | 133 ++++++++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.h  |   4 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c   |  30 ++++-
 drivers/gpu/drm/msm/msm_atomic.c         |  11 ++
 drivers/gpu/drm/msm/msm_drv.h            |   1 +
 drivers/gpu/drm/msm/msm_kms.c            |   1 +
 drivers/gpu/drm/msm/msm_kms.h            |   9 ++
 9 files changed, 185 insertions(+), 9 deletions(-)


base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f
-- 
2.56.1

