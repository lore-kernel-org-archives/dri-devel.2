Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2598E606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=gVDYcSoI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EFAF10E518;
	Thu, 24 Dec 2026 16:57:53 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B72CB10E518
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 16:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1798131312; x=1798390512;
 bh=/xF/8Gr04AHAopRtOPs1opi256bsj2riKRBVolmaqHY=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=gVDYcSoI/DnCTCp/xInvsh9u/U9N8t11N4nvbsHKbtUVqXF1Sbsr9wAacTbsOGHUX
 nc1GjcEzOgsX7TMJ7VWVbd+pqRiR0QiXUEOBrKpONmFUwlqH+kKSd+2/c6vuxXTk7X
 6YNueOBZIOkmXZM8pAJDB6djh8HW/qfTfMpoTIUAVwrJKdjnRC+pZ/dgxpNynCKXWm
 szpb0uS0D7TUSOI6o0Vf6djuFWD1Xl6I7NNOLJ4aPkQOIbrFQoYP7ULKD8CPKKLykb
 /OPTSZT+YkdPaUMjR5FCbVtNbmsmgLv9CrKPGTvNVoDUy0oDsrPMzfJ1++J6bCvog8
 DpuYp6lWSHcfQ==
X-Pm-Submission-Id: 4jwFNC579Gz2Sd43
From: "Beat M. Liechti" <beat@softbase.tech>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>,
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] drm/msm/dpu: clear stale mixer state when
 reassigning CRTC resources
Date: Thu, 24 Dec 2026 17:55:07 +0100
Message-ID: <20261224165507.17702-1-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
References: <20261219-dpu-no-resource-swap-v3-v4-0-bc2ca86ca387@softbase.tech>
 <20261219-dpu-no-resource-swap-v3-v4-1-bc2ca86ca387@softbase.tech>
 <sashiko-outbox-279606@kernel.org>
 <20261219154003.33024-1-beat@softbase.tech>
 <179812256487.2039800.15463528572196046351@oss.qualcomm.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 09:29:24AM -0500, Tyler Baker wrote:
> Since a DSPP is wired to its mixer, reserving it whenever the mixer has
> one lets modesets disable unused PCC and GC. Here are the main dpu_rm.c
> hunks on top of v4:
> [...]
> The rest is in dpu_crtc_check_mode_changed: check that num_mixers > 0
> and every mixer has a DSPP, not just the first. Feel free to fold this
> into v5, or I can send the full patch on top. Happy to test v5 here.

Hi Tyler,

Thanks a lot for reproducing this and for the fix.

I had a v5 ready that turned off the unreserved DSPPs in
_dpu_crtc_setup_cp_blocks(), but I prefer your approach. It is simpler,
and it also avoids the modeset for the first LUT or CTM when all mixers
have a DSPP.

I have folded it into v5, including the check of all mixers in
dpu_crtc_check_mode_changed(). It passes my tests on the T14s Gen 6
(X1E78100), including the leftover color case that failed with v4.

Is Suggested-by fine for you, or would you prefer Co-developed-by with
your Signed-off-by? I will send v5 once I know.

It would be great if you could test it on Eliza then.

Kind regards,
Beat
