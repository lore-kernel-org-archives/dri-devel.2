Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD83606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ddk/20Ua
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE09710ECF8;
	Fri, 11 Dec 2026 15:32:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75B1F10ECF8
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:32:08 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBEvOX22304148
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:32:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=g2dReoj1zxCfTtx+
 0Fx9LxaQTFo039+xHEBnbhCyNbbj2ALhsiE8yVSMH4Fj4LHLCKf5RbJ7YCo7Ji4k
 gfp39ZBe3srgkj23P9ryKb409xoF6g2h7lIDsFCFu9rjrZo7sjJyPn0aAwt/FDCN
 QKAN1ZN08//vPdWgxI6SNb3j6piZ0GGtHRN4hpynQ0VcKf/XqJKo9afXwV0nsFjQ
 0jPIF74vXvIUgZXFWhJJi7dEVCbOyLPzAHTAe6nNYfUc0vJirSuo0Hu2Af94r7FB
 ov4Tovx09+qN3KvDaJW5FC/bm7DSqbaPKCCzM54rnWJnmCaGVZLctKcQQ/q5u1Xw
 fsql+Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukhv60-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f0329e57eeso10614245ad.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:32:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003126; cv=none;
 d=google.com; s=arc-20260327;
 b=Fr1ODXOf/bAS1mbus5YIjRH+2LCqlO67eD4Tm4h4+3XKT+2c+Gp73qW0+9odZg22Yg
 pFj7SpvlHRo7qtw8oqA3bClD/p0QxNGHYowjecn2HsOxwrQ3khUlIjPKaw+TsKTvsZO1
 S96lFOp+nOSCzvkbxShkRddag4LNYCZ01QHzp1R+3MpVmClAd66URstnIntLOAaoA+Kl
 gt4PPNa0VILawmsOwDjZAq6y6gvpqdajkwNfLVXFpaYLbCRCAV9tw6zpH3qXu1NoEHBN
 c1/QFwQkIJ+25umAO2XF0MfHkaM3eivPfdjCeIhd7nTwx8LGTMZLqyuggOaWK6XAuYbA
 c/5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
 fh=+WGaNO3E/SyKNEVKN/9wM0VsEbJRGjZHJ3Ng4WNPQNU=;
 b=tDYsebmegXqLRuEBLNaSzxQY8FoDP7VT6MD6DusurmCM/B9mrhyF2mfpSRx4fA8cAB
 TbrBVt/9OZW2vC1b/TZ8JhrlEqP5U8auLnjXi8EzKVgPTRqC/bi+8CPLMgFEcUwotap8
 D6eXe7IZURo4m8MmykPgMOMOQAIEngf82pwscu/VEOVl6g++xsS+jsHmvkRMPB6tmwGp
 F9AUtIOmqSvqpD8oGbNwGkRrTj3gUfw8oe6mMJ1r0cKgiPW7qBv2qevuyq4p8l1/m7VJ
 9vak1i+lACiXp3+EI2vmQMHh8HIVeDf5shJwsJb5uAAgwsFhyc4GbK+M2giebNmqrXwL
 JoGw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797003126; x=1797607926;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
 b=ddk/20UahXWEnjIe4TN9MlKKveytir9Bg79oRYz7wePuDBtw4lc0WmgtTuoDb67liy
 TSdRg3RWCWsy+hsj+NzgSk1eTwNEgalnDxiNngVunEXCFDtDWN6rvERoxMUyTMw8Wstq
 ZRbSB8ag0l/ggWmBC2R/rQT0HDzmSuoNZBoMapKTRze9tI/ZGyBOTLJxx29CcCVeMamV
 b3Mr22zA6h6SNaoatFgYBdaMT3kOooSBxixDPN81exN/LwuRt6Gkt+B7G9ukYCjIKbnw
 5l2mtNzzXnw87hN1xSuHYA3k9m+ulI/c0szXpBGtLX8jEySt8B/1VuT63g8f7M72AXCL
 +o2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797003126; x=1797607926;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
 b=0DVtOoD03Rakja0667165hSJFGuhDHQkPX5YwlEt/hYIYmbaAf9IPZwbsWAQ4m3ZKk
 y5N2fBgY6sRT0RVaVDww9khaTMFWFMt+/T+rXhFa8OVRxwLOy9JkmZhciYD4yPwL92IY
 mVfcAsaMSF9D4PSavUqATDyibw8ijkvnxLuCmHavt9XXTE28kWimKcbxzrW+kdZozm/n
 JKvxdfCdwPvsRq16vojJsG6f2VBM5+2t8YkY4jgG13W29BLRXAEb0r/41Y8KvMIPOQXQ
 FkHJbvf/rqrrOngySzyK+BI8oLrWEtwCvstifcA5gSY7A+J+Uh7hhKkOydLzYGMoGaY/
 Xzvg==
X-Forwarded-Encrypted: i=1;
 AL+hErFGKKMpnQuoWsz7QZv8KxSwV5DAPgNZRve/774QSgMrBqp39RMn9fbiRzgyIbHWBAHoMeF7LrT6dvw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGeD1ft7nYuiID/dYb3QJs8kyHgPzuaYh80/RdHNgDQfPO8Uon/
 dMujt70M+xfW8wRpdMpbgez6Gd7aFWcKpuGODFpV+XHk0twUKysBjYUnTy2iLQYk5hcPEeV/91V
 L5LmiBz6xhRytQ6iidEV/Ry7lBiw8/gTXMJ8KJ8hDPa0S/LJkfTGc1QhecHuMR7NvhFZd+JkiHZ
 Smu4xqDGyLZnaOAoAmn71mNifb9fz8V+XMCcLjocSv9KRMCQ==
X-Gm-Gg: AZFdTZdhqzX7jQcUaKSGWY4LAUHGdU0wvIw1m8u7D0ARJ/HOCBQb/W56g5NYIB9OEgR
 CokMp/e7m26T7QfhOdtGtPbzlSDxXTSBvSmQptRN79samlsRcebhcLaU4+9Tu8/UeEfLRrYN9Bp
 Znc/J3s7zc1XdtbA4W4BYFck/KdYVd/v4l+Rz0wOuHcqlBhmrO5yM3EvfPFTWt0lUxnkz9
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34560435ad.4.1797003126390; 
 Fri, 11 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34559995ad.4.1797003125842; Fri, 11 Dec 2026
 07:32:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
 <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
In-Reply-To: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:31:54 +0100
X-Gm-Features: Aa3M54o0AHyDZKzV7xTB8re2JQy-tjE6ZCuWHLIgFxcrYzvUgzyQ99gUq9qfpQc
Message-ID: <CAPx+jO8U6-AcVDoHaWKQyXT0vNekLXWPNH3KHrkVJTxZfCRyvg@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: HhaF4nvWkRa3ZeegIibcCXB2E1ah4msG
X-Proofpoint-ORIG-GUID: HhaF4nvWkRa3ZeegIibcCXB2E1ah4msG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXyjmcMx+O9WIo
 aVHRyqx2GGuXYKbSf5xNBfFRQfh65ymV4NEIYyLb8iGsV+TE0czcXgc54a+8H+RMlZbYoHGXsQz
 IE02gXa0oG13yT6CsS9GbpFAQMX/U7yLOnzyNYBYr0y1BRhqSzcCesbioYGZLR7FFbuzQA06Mpr
 Tqr4xrT2McU07smGngUfonadaeJ1YkwGqO+v4Z7mkogYzXRGdVlS8Do1kTKKkvYlEiuhRCP2hJr
 Z0d1UBtN9OyyzMqm1M9uOx0wY/y6lgEW4xUfzLyVgHmbqP1U1PLpfbRCS2seTJdMNL1mOexF73E
 ZeWfOK+m2F5aCMEiAc3qhxgtjtsLUqFaTxxY2lMl3f/YXAogOL9t9l4WVX1IKQ9+V/b0XJ2mrGx
 vYHNIFRUJNJJEa/wlxmvCrAbl1DrHDMbG4k++XKYCVy3EoS2cHUDaZ6sQ07yq/l9GqHzrMD6KGO
 SqQ11MjhvrKJPyG3OIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX1xEsHa7JYFjj
 lMBuff5wc9RkEgj0Jue6P3ZyC9IXBoiIjQbf3C+aD0byf1DvDsHk2n5yEp+NEakUMcVCH53lj6I
 qFb8p4dbzknl03z3PKk6Q0ZPf6WT5P8=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c1777 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=ez_H8jcoNtZoNmzgZRYA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 4:05=E2=80=AFPM Neil Armstrong
<neil.armstrong@linaro.org> wrote:
>
> On 12/11/26 15:36, Ulf Hansson wrote:
> > On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
> > <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
> >>
> >> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >>
> >> When a power domain is found already powered on at probe time (typical=
ly
> >> the VPU domain left enabled by the bootloader), the driver registers t=
he
> >> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> >> meson_ee_pwrc_on(). As a result, the memory power-down bits of the dom=
ain
> >> are not touched.
> >>
> >> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> >> bootloader that enabled the VPU without waking every memory block
> >> leaves those memories powered down, and nothing in the genpd framework
> >> will wake them since pm_runtime_resume_and_get() is a no-op for an
> >> always-on domain.
> >>
> >> This is a preparatory change: a following patch drops the explicit
> >> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on t=
he
> >> power domain to power the HDMITX memory.
> >>
> >> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >
> > This looks like a standalone improvement for the pmdomain driver that
> > I could pick up for v7.5? Please let me know if you want me to queue
> > this.
>
> Yes please queue it, and add my:
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks, done!
