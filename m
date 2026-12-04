Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0E5606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ao4jf7vq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B676810FB9D;
	Tue,  8 Dec 2026 15:43:16 +0000 (UTC)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45F9010E2FA
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:58:18 +0000 (UTC)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f03920c477so7076475ad.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 00:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796374698; x=1796979498; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
 b=Ao4jf7vqJy2WXhYG1Obfsmf5Upxy5OUkrhcqSsh7+O/y+Z1su1RAnb97+apd4uihRf
 +y4b/fHxKbD/qEJ5HWYEAmapcbTS1+AlcQIB+GGGfi1rjiI7A3VE6tH5MNN0GnpprYdC
 dadsirqc73aHdRfZhOsv3ndW5NtroJO6yTroxuQ63HOSdHqCTyTSF7eq0ClMdzou+4I7
 2RsdflKBDkCGWoejFvQf9iJoHStNs08vFBGqGV5cqpj9ewl/XmjcH0lxyd+ZqA/rkK4j
 ln0gh3y+phRlRl0k9dLElm11TPwRnbt8fh6kqh5tuJNlr/IzXeSD8wRCpXdx4PVBlAuV
 kY7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796374698; x=1796979498;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LCe1L1faUZxFKtpK0iTqnW1/UEOLppZNMA7j0aWiyzQ=;
 b=FOm9E7KTIazXtqwZ5vRtyIABzBCG/f3je1kjtQrmled0K001iuirzapTS4NX4Fh5z8
 fC9ghww4EP4qwJJadYbEq72wq8T6Dk6P3TmzWBxLUfExH3vZlhgIq5dEkqsTcuRQKUCr
 8x5WdyESGrn6GgHJVrQPgDG11dNTklLAd2+7fPiqwkcxSrMVn04HsiDcQxMUFo+sTVXV
 eo/eQEgDMrX65IxbKEIueY3gDZcGinM76T75glhWxuM1R2EH9M/FWSHdhxnExCrnz3Fz
 Fvl2b8zx+y1rTqYct20NCmxAbLWRSJaKECz9s8q5d62Ou780j2RMfL9qehVo+eUzSl3n
 k2ZA==
X-Forwarded-Encrypted: i=1;
 AL+hErFCjCJsoas7S2agMLvc8cYdPGaTEd3e4pzNQXOkMorUlHcI3m33YA8pmxgmFCsEOgQ0ASOTZMxHubs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9s/UGFmOzasiLp9g1JVe0FbUH3wk7E+Hp8GhgCDmxqWXeuw2xA
 RfomewVc4UTx6elA4qsuBUTDeff9JzRkPp0S1pNDJKHrtxMuEOmURFU=
X-Gm-Gg: AZFdTZeIr96l4v7BswSiO83EQaowHB4pM6jOK2sRczxe2HADF6xFtExWpukI7BK1fi2
 jnnykWzFRy+94d1p4wIrfoV5tm9ngu8N376ylA5jBDDlXrHpfxWiIOPEjViMf6Uw24BBPAlI5OV
 C1l89ysfNPDsylRgULFdbWrs89kkfELEZMwx3gA38S8nyEUbf9Sbm0Kdavm/uwRMIJUcbUhV8v+
 VWB6XXxi0os2PitX/lC41yo/4QnTJsj8bz4b25o5tihf9TIZ1Sm13iawUds4s3XFe+s0MlCf0kl
 awseu5fOIsPwn8Ge16L1XyPyrb9lcK4grJVPp6J6k5lh3ijndL41irG+Slctf+7agYMU09P5lwo
 SbIYgHQCfFiRfy/FzcWeZem0Ww/NhnhAFI27L2hWLjYnq33eJ6IsjuFyXPvnMFXtxkSLEh2HgFD
 qNcxHDdqSuX/eoMmsHMMMaxZRGzw8m51BMEYHXZEuAS0lfCJETPZs8FjE6w/4qYOuI29pVzdD6D
 MxBUeCjLxDIxRTbfimnsOc5miRt3Eg0lnCDRayrmbIc1zR+BWFu7pRKqLEs0/E/0MvLmvkqUf2w
 yhPTnvWN5lVpdGaGOj26JvfOYSAkFbpQFg9MSNfTQc9KYWTzCko0XqTAxsfWXg==
X-Received: by 2002:a17:90b:4c4d:b0:3a8:59d3:5317 with SMTP id
 98e67ed59e1d1-3b5e067af58mr1074367a91.32.1796374697712; 
 Fri, 04 Dec 2026 00:58:17 -0800 (PST)
Received: from [10.1.1.198] ([71.212.222.246])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d10d11sm8426300a91.6.2026.12.04.00.58.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:58:16 -0800 (PST)
Message-ID: <564c699b-394e-4111-b603-004be2e415e9@gmail.com>
Date: Fri, 4 Dec 2026 00:58:15 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
To: Liviu Nicoara <lnicoara@thinkoid.org>,
 Thorsten Leemhuis <regressions@leemhuis.info>,
 Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>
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
References: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
 <20261202131230.26167-1-lnicoara@thinkoid.org>
Content-Language: en-US
From: Burke Cates <burke.cates@gmail.com>
In-Reply-To: <20261202131230.26167-1-lnicoara@thinkoid.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 08:12:30 -0500, Liviu Nicoara wrote:
> When the external DP attach fails to enable ctrl_link (-16) during
> .atomic_enable() and the connector is then turned off, the unguarded
> msm_dp_ctrl_off_link() in msm_dp_display_unprepare() takes an EL1
> synchronous external abort and the machine resets seconds later:

Thanks for the report. That failure is in msm_dp_ctrl_on_link(), so
.atomic_enable() returns before power_on is set, and with the patch
msm_dp_display_unprepare() skips msm_dp_ctrl_off_link() in that case.
I expect it to cover your crash.

> From the disassembly of msm_dp_ctrl_off_link+0x4c, the faulting
> instruction (b9400020: ldr w0, [x1]) is the first REG_DP_MAINLINK_CTRL
> read inside msm_dp_ctrl_mainlink_disable(), before DP_SW_RESET is
> reached.

That answers the question my notes left open: the A16 resets without
a log, so I could not tell which access faults. The commit message
only mentions the write to REG_DP_MAINLINK_CTRL; if a v2 is wanted,
I will say there that the read already faults.

> I have not rebuilt with Burke's patch yet, so no Tested-by, just
> confirming the regression is live on mainline X1E80100.

A Tested-by would help if you find the time.

One update to my earlier reply: Gianfranco Mariotti's v3, posted on
2026-12-02, now covers this path too. Its 08/11 adds dp->prepared and
returns early from msm_dp_display_unprepare() when the link was never
prepared:
https://lore.kernel.org/all/20261202234640.9379-9-gianfranco.mariotti94@gmail.com/

That patch is part of an 11-patch series based on msm-next, and
sashiko-bot raised an open eDP PHY question on it, so for -rc I
think the small fix is the safer choice; 08/11 would then need a
trivial rebase. The patch still applies to current mainline and
drm-fixes.

An AI coding assistant helped check the trees and draft this reply.

Thanks,
Burke
