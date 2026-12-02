Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808AC606A332
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=U+7ew1KC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D6215112D29;
	Fri,  4 Dec 2026 07:59:54 +0000 (UTC)
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D29761121A9
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:12:47 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-9496577d4c4so1460025485a.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 05:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796217167; x=1796821967;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
 b=U+7ew1KCCpu4cdngkiS5O7/F42fOeO/hsyNRIBdCLeCoPbKiZcHeST3xHZYYWj0quN
 Yc/kKVK6ckKt42wh0TZoxE/pXNnPjjfompUU1VEZHGma5U/tEfYaLgzC1Ncptdzj7+w1
 P30ojIhGkWBv6xZuS6BnTI+kt0JWh5Qvd6Rs1AquEm5avUIWBofO9OHZ8fVqPBvIFQ/B
 U7PRrsr8Bgh0L/NLhM992OJ9Q/BFp76XwkWu9NRxWnXxD48kmZlxfp/WT3DCTk2LoGdP
 0k0s9RhfB2J7g8z1DHb6jJzTqfrxxHF70AgvXdf+AvAX67Mt1fPqMF915w+DEqZikWkz
 nVCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796217167; x=1796821967;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
 b=iLkvfXqfq6UBdcDL8tZkoJsDD28Cx1uI/de2nRq+9kT7oKdfqiPcFlDKmCvS7cMdvA
 56XqHiBm2tLUAaRk+zr52aBhb3wCee0Vg2n1fXmh2vqrna16/3PH4W/GGrfYNqteNpT3
 8NuBcD+R51D1wl/3/bSlhp5A+XadZSzYGm7vSw4goEJTNxAwIFwQRVbM2HaiV60/PNJX
 7UPjXooUV01/hPgBZqEv2h8A2n1uE+cYsEEAPV26U/1dYw2cneyNS+jVoq6fIio4VN+F
 FLTS5y5V3LvquzsZ4q/eoGxL1asj0kOJApuW+Q+UBT0XMki6YbYkPts4SbXCPIUsKlX7
 9tvg==
X-Forwarded-Encrypted: i=1;
 AL+hErF/FJUkU6prfdgbsdkhLHwmw9s94auwJaVayVtyhpl19kTSsOCuUCDu42meLSnLKYlpKcxt1JzhCqU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8QEiu7N5NnoyQrIQYQ6MPFmZa5/tmkboEh5qC5+Ty0UdBswaoF
 HKbHj+3QTwgPk/YF5Z8GTxoRWYNTjLU2/XVceNU+vf6RB1VpYdn/4Z6aj354V8UkOWE=
X-Gm-Gg: AZFdTZeWtcAeBpgSbvnaiQKlx4dXbpu6zKFaVaM07UuyEUILGVOT7wOED0O4xGHpMAd
 RaPTFB9M7MvEmmGqHyuyhyyfQqCFx7kcoGfmrNl9DEHNgljVVrBoyNuXgMmV+WuDMix9VbTf+CC
 JU/f0JM51KKXRO0WizKhP7U8UFSglI1Hj0EWjg9RyuE1Jj8kzrqSd4jv9wkHxNIHLUXoqiWbnnm
 aU5UuhJMMS5wjhWjGLkHDHcDQupDCp8ZrxjJBK/KFva8VxVYyG5XpW9Hu5OqViq7/F1rw0LOtgg
 A9U2I5ysdf6ODj5emnLz/r3IuyCaPJ11tZACuK2SMdYBDj2JCPe0zfnotm0ZtgFnXdbyrlHOBPD
 M9ymh7GqA6ssk9xWRAQkk7d9Gc1/ghk0HhP6obiW94bto3dqRBhLOqqtTDZsH3fcYfJatwAub6e
 kGp5nXGLFG0b6mMW6yJXqTCQtIBaJobjy6t+1EcrxnPjGXwQV6APza1GLpIKP665FGCoGR2v+XY
 NrXOGyIhfiP5IMDAF7y8ISVNbNPgzP7qsvIXKF7UZg0ZdXhUq2J3XLARHPgzWQJfyy/RhJ3qaYU
 ewfcQQ==
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id
 af79cd13be357-949b3402246mr6992834485a.3.1796217166542; 
 Wed, 02 Dec 2026 05:12:46 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::4])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949c555faf9sm2986484285a.0.2026.12.02.05.12.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:12:46 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
 Burke Cates <burke.cates@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Wed,  2 Dec 2026 08:12:30 -0500
Message-ID: <20261202131230.26167-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
References: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 12:18:17 +0100, Thorsten Leemhuis wrote:
> Given that we are close to -rc6 (which is where Linus wants all known
> regressions to be fixed), I'm considering to ask Linus to pull this
> straight from the list.
>
> Dave, Sima: Or do you want to pick this up for this weeks -fixes pull?

Another data point for taking this in -rc6: this regression also hits
organically on mainline-supported X1E80100 (Dell XPS 13 9345, external
USB-C DisplayPort monitor) running v7.4-rc5 with unmodified
drivers/gpu/drm/msm (the only local patches are board DTS additions for
audio, camera, and thermal zones).

When the external DP attach fails to enable ctrl_link (-16) during
.atomic_enable() and the connector is then turned off, the unguarded
msm_dp_ctrl_off_link() in msm_dp_display_unprepare() takes an EL1
synchronous external abort and the machine resets seconds later:

  [   21.612656] disp_cc_mdss_dptx1_link_clk status stuck at 'off'
  [   21.612665] WARNING: drivers/clk/qcom/clk-branch.c:87 at clk_branch_toggle+0x180/0x1a4, CPU#5: tyler/1463
  [   21.612999] Failed to enable clk 'ctrl_link': -16
  [   21.613001] [drm:msm_dp_ctrl_enable_mainlink_clocks [msm]] *ERROR* Unable to start link clocks. ret=-16
  [   21.613013] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* Failed link training (rc=-16)
  [   21.613024] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* DP display prepare failed, rc=-16
  [   22.134699] Internal error: synchronous external abort: 0000000096001610 [#1]  SMP
  [   22.134828] CPU: 5 UID: 1001 PID: 1463 Comm: tyler Tainted: G   M    W           7.4.0-rc5-1.1-aarch64-ARTIX #1 PREEMPT(full)
  [   22.134832] Hardware name: Dell Inc. XPS 13 9345/0W8JXV, BIOS 2.15.0 08/31/2026
  [   22.134836] pc : msm_dp_ctrl_off_link+0x4c/0xa8 [msm]
  [   22.134853] lr : msm_dp_ctrl_off_link+0x44/0xa8 [msm]
  [   22.134888] Call trace:
  [   22.134889]  msm_dp_ctrl_off_link+0x4c/0xa8 [msm] (P)
  [   22.134901]  msm_dp_display_atomic_post_disable+0x64/0x190 [msm]
  [   22.134911]  msm_dp_bridge_atomic_post_disable+0x18/0x40 [msm]
  [   22.134921]  drm_atomic_bridge_chain_post_disable+0x88/0x260 [drm]
  [   22.134934]  drm_atomic_helper_commit_encoder_bridge_post_disable+0xf8/0x19c [drm_kms_helper]
  [   22.134940]  drm_atomic_helper_commit_modeset_disables+0x2c/0x80 [drm_kms_helper]
  [   22.134944]  msm_atomic_commit_tail+0x198/0x590 [msm]
  [   22.135032] Code: 9129c063 97f5b6aa f9401a61 d503201f (b9400020)

From the disassembly of msm_dp_ctrl_off_link+0x4c, the faulting
instruction (b9400020: ldr w0, [x1]) is the first REG_DP_MAINLINK_CTRL
read inside msm_dp_ctrl_mainlink_disable(), before DP_SW_RESET is
reached.

On v7.2.14 (before 1bda647ce61b), the same disp_cc_mdss_dptx1_link_clk
-16 failure hit six times in one boot without taking an abort, because
msm_dp_display_disable() returned early on !power_on.

I have not rebuilt with Burke's patch yet, so no Tested-by, just
confirming the regression is live on mainline X1E80100.

Thanks,
Liviu
