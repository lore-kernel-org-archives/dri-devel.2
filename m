Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259FB606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RiGnsIIi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27B7910EDDF;
	Mon, 21 Dec 2026 08:36:18 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1343110E56E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:09:20 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so23340975e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797840558; x=1798445358; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
 b=RiGnsIIik1bEE7aeIKykOpPrNvzV/+cajp59Oa7YkixxJtlPgqTlNbSEOzI2UklfVp
 g5oBifg3+XNcA+XX06z9uht7DRWc/cnw61DpXVG9BBGP6w69tl8QOeg4znmakuYJUp8l
 ENyQXyx1xzpUkCXC183VVr0h9lYYuOWSAf+2bt+L0OP+VxV1rlHIdlRDdIftvj087Ri8
 rSp/XNb391nK1WFiMHmEIe9WKYe8e9nNO/h6AKo2mIO+AXSri1T2hlcd+CcGZewcxxTp
 /McDJ/LEycLEhxw8Fzd2HKmE4AaEejUOEXNK447Gl3zk/7keZMJvrAPURuvrxh2QxcQz
 dJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840558; x=1798445358;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
 b=myv0LWVp17TNi2guBVixOEE22lkBZ2uvsyb2KPuENvETzqJwawjPILwa3zQ1UdV8dj
 acBYFzjt7Xe8oEX1kwKjGVDO9NOl17aCb+K+FyAA5Ql0hk71QKkCAUlgUeK/xDTcPjEm
 qInzTqhIYHojZkSMV/Cy5IBe0CvTVbR06kJtG3gxYzzLzouwvSHEfTOoljAbCL4xCzXo
 1nihPiFKqSXnPU7L7ejeVuHGiJ679Nm3B+vpVEa752N5hsFYtYRCzlyD9D+DgWgeouRp
 z9w18kDemLksE2soDZQ+F1zbgU/raRswHKCnfTQjft/orbqXXB9DLhuj30HtmkQFKdoJ
 HkLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG87rb4PgXoWr3cTpdjzs6FcoeWrg0H35hhEWdEctXj8OPihKChAqgKnZH0QH84jMrPT6OmIOdZoog=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGdfKKx0mdTQ6tJ11MyEk6Galx+22gmXovryTFwQ9JulER97oi0
 TWHJSczh1bWLNVAwl1tdur0x/eJtByAhC33dLcAa7NCz15rHygoCdObB
X-Gm-Gg: AZFdTZdCe5V22mYF8oF60HI2LS7Q0FSG3IYY03erF00/cRGQaLzfQncmEPiVW0lAibk
 OC50/x7TnwSdJ6QnaVpdQG4iRRz3LLtlAZHnzMzhjBypmdak2BT3FVm3iDWJR2wf5dDO8jmmxpv
 64zJI8PJ3pAhozve6yJVrG90lf6YR6p7KeEwzjh0697TE0aMDcXCb1zpFzJmBwlLAEwPLFr16+z
 3gYcp7L7WUgW1XFyNpoAFzC2QxXnH2Qn7PeyqxrqfC/v4Gh7GO0MvrgHanHjRvU0L25ZFVQ5/0+
 MLJuK+JT0PW3+jOEQNNc05fQn81jdJ+qMwpqcAxdabjQOZFO3UmFv4OIV/iyCA/EbGwPC2ZhYE9
 KD6YHaDv4uzedhcMguMUuBSI/dNcTFywnnV2i1N2cZmkcKlEUZErrg6tfJ1RQwEts3FDVHDDs7h
 RI5RH7nbLV5YijBYlq5u0/LfNDdIWFHFO9DrYHy2TCQ22Ktr2gkkyf1REjbYh4sibcztvzVLdVO
 vdB7/ulNi5SVbNAwknCfZ9zxQpf5XLS2uCmndur8pVhMYWGY4FJzQB8CPKQxmxJCTDhL1Nlf1Ii
 b+0iXU1I2p/IQsnD0R+KHyt9BMI3lf/g9O+y/XkaKbrQQJKuXKpeS77iN5StiRgpvhm3GUc=
X-Received: by 2002:a05:600c:a46:b0:4bd:a1a5:451e with SMTP id
 5b1f17b1804b1-4bdb26a58d0mr98762315e9.0.1797840558393; 
 Mon, 21 Dec 2026 00:09:18 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:09:17 -0800 (PST)
From: zzz4android@gmail.com
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maxime Ripard <mripard@kernel.org>, Joonhoe Kim <26rote@gmail.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, Teguh Sobirin <teguh@sobir.in>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
 Rajesh Yadav <ryadav@codeaurora.org>, Sean Paul <seanpaul@chromium.org>,
 Jeykumar Sankaran <jsanka@codeaurora.org>,
 Chandan Uddaraju <chandanu@codeaurora.org>,
 Sravanthi Kollukuduru <skolluku@codeaurora.org>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Archit Taneja <architt@codeaurora.org>,
 Jani Nikula <jani.nikula@intel.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Peter Zmanovsky <zzz4android@gmail.com>, stable@vger.kernel.org,
 lvc-project@linuxtesting.org
Subject: [PATCH 0/2] drm/msm/dpu: avoid division by zero from
 drm_mode_vrefresh()
Date: Mon, 21 Dec 2026 13:09:12 +0500
Message-ID: <20261221080914.4731-1-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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

From: Peter Zmanovsky <zzz4android@gmail.com>

drm_mode_vrefresh() can return 0 in more cases than one might expect: for a
mode with a zero htotal or vtotal, when the calculation overflows, and when
the result rounds down to zero because the pixel clock is too low for the
given totals. Two DPU encoder paths divide by that value, so division by
zero is possible.

Patch 1 changes the frame-done timer, which is a watchdog, to fall back
to 60 Hz when the refresh rate is zero instead of dividing by it.

Patch 2 makes the tearcheck setup take the same early return
that already exists for an invalid vsync clock, which leaves the tearcheck
disabled rather than programming it with a bogus value.

The two patches are independent and can be applied in either order.

Peter Zmanovsky (2):
  drm/msm/dpu: avoid division by zero for a zero-vrefresh mode
  drm/msm/dpu: avoid division by zero in command-mode tearcheck

 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c    | 18 ++++++++++++++++--
 .../drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c   | 10 ++++++++--
 2 files changed, 24 insertions(+), 4 deletions(-)


base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
-- 
2.43.0

