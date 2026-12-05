Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C376606A32D
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 02:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TNrS5QoP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B4A510E1A2;
	Sat,  5 Dec 2026 02:59:28 +0000 (UTC)
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFA0310E1A2
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 02:59:21 +0000 (UTC)
Received: by mail-yx1-f72.google.com with SMTP id
 956f58d0204a3-677c4ca22c5so2553723d50.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 18:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796439561; x=1797044361;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lRRj/cQF0fzZCj7nV42CwgTkajGnUcGxi/THqPrb9U4=;
 b=TNrS5QoP5Dw5TxA5Mo/75FLfFYYJDaURGKxU0kvOlEkEwfUATcLG7ZbfKRj6lLGGeR
 /U6OkvtGduJqjLLEHvwu9zKsxOF3cRSjcbto38/5DJJOgot1oGv6ASNyxoYyGc1pTEfB
 tvxpKBP92pK8f1rWTKSyTwsog4g4rJiGxPz3JIg5r9J0xYONzHg0+WgC0brwcjjQiNfh
 DN8wQ5SRWyYiNoQkLBfO4y7qMM22Hl72n/JmK5esMGIwuKlmldFJtkjmPo2ju5ENL4U3
 K5G3R7//kJWYso/cvmDMSAgeKEy5PcPrd4ERiJIWebU6Md0iLk1PZjpnQaKfNtkx5+h4
 a50A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796439561; x=1797044361;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lRRj/cQF0fzZCj7nV42CwgTkajGnUcGxi/THqPrb9U4=;
 b=jMNHUE4zx2wX3kKFsZb6ZyBfTjLvJvPaSSrtj8s0gEP+a/SONTh1bjY3F31lcQeDNt
 W7/UtVehzyxA79yNBHTp5RFfmf0VNQ6r03YdtJuiJOwMZbVz+hKkjyWkiAfqLxdbLnq9
 h4j7OrE02tt8ri1RURPTVLshccBSfT9Hp7eRzPAzF8NuZYLRQ5Dw7iFOSjfOXAvVIZTa
 BPlOByvbFJM4zaaVoHPHb9mjyPWHkU0K2hyVqBST9oMBEH6khP4/tuKop162Xh5bMBP6
 17UhmmOEHixOmAUVOPuHZgsef31ny6VNc4j1jSQQQZ2yFitzm4YKPysxm97DXRVeVo6D
 JDxg==
X-Gm-Message-State: AB4q+uF3sXN3a/UbL8KyZoiSBrLrDY5HT6HznARNfG0e7ei09kd4LfkW
 vmzn2iDVtv8sF/1VmSp5dRKsQb//YIvXDUvPaT//pUz638kK9HwBlvoysjXB1QvUpjWBC5GDcTJ
 lXbt9okDtTxm3Kg==
X-Received: from yxn17.prod.google.com ([2002:a05:690e:91:b0:67b:ebbb:a796])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:134a:b0:67d:c046:4f80 with SMTP id
 956f58d0204a3-67f6ec4adb7mr2094903d50.17.1796439560409; 
 Fri, 04 Dec 2026 18:59:20 -0800 (PST)
Date: Fri,  4 Dec 2026 21:59:19 -0500
In-Reply-To: <20261111160814.21326-1-mwen@igalia.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205025919.4072537-1-gildekel@google.com>
Subject: Re: [PATCH v5 00/15] drm/atomic: only add states of active or
 transient active colorops
From: Gil Dekel <gildekel@google.com>
To: Melissa Wen <mwen@igalia.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 Uma Shankar <uma.shankar@intel.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Sean Paul <sean@poorly.run>, airlied@gmail.com, 
 simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de, 
 maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com, 
 alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com, 
 harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr, 
 daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, 
 Xaver Hugl <xaver.hugl@gmail.com>,
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
 freedreno@lists.freedesktop.org, louis.chauvet@bootlin.com, 
 John Harrison <John.Harrison@igalia.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Melissa,

Follow-up from hardware testing of the DRM core patches in this series
(03, 06, 07, 08, 14) backported onto a 6.18-based kernel on Intel
Panther Lake (xe / i915 display, eDP + 2x DP; AMD patches not tested):

- IGT: kms_colorop (check-plane-colorop-ids passes; plane subtests skip
  without writeback), kms_color (degamma, gamma, ctm, deep-color), and
  kms_vrr (flipline) all pass with zero regressions and zero kernel
  warnings or FIFO underruns.
- Direct DRM atomic + Pipe-CRC checks (3x4 CTM on primary plane):
  * 03/15: DPMS off/on modeset (ACTIVE=0 -> 1) preserves the active
    pipeline CTM on both stock upstream i915 and with committed-state
    fallback.
  * 06/15: mutating an inactive colorop (COLOR_PIPELINE=0) returns
    -EINVAL; clearing colorops (BYPASS=1, DATA=0) in the same commit
    that deactivates P1 -> 0 succeeds, while repeating those same
    no-op writes when already 0 -> 0 (or writing BYPASS=1 on an
    already-bypassed inactive colorop) returns -EINVAL, matching the
    question raised on 06/15.
  * 08/15: BYPASS=0 + DATA=0 returns -EINVAL and reproduces the double
    debug log noted on 08/15 ("enabled without a DATA blob" followed by
    "isn't in an active color pipeline.").
- i915/xe note (Chaitanya, Uma): no regressions on stock upstream i915.
  As expected, stock i915 still clears plane_state->hw on normal
  FB_ID-only flips and does not reload persisted colorop state on
  0 -> P1 re-selects until i915 adds the committed-state fallback
  counterpart to 13/15; with that i915 fallback applied locally, flip
  persistence, P1 -> 0 disable, 0 -> P1 re-select, and post-DPMS
  re-select all match expected CRCs.
- Internal Googlebook display/color, compositor, and HAL test suites
  also passed with zero commit failures.

Holding off on Tested-by tags for now while the 06/15 and 08/15 items
are settled (and since the AMD patches were not tested); happy to
re-test and add Tested-by on the DRM core patches in v6.

Assisted-by: Gemini

Thanks,
Gil
