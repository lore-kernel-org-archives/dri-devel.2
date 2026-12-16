Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53F2606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N1yjJhsL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZFkbZLv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B9D610E56E;
	Wed, 16 Dec 2026 07:50:08 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31A7810E56E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:49:57 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG1bV5N1745188
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:49:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Lp20ykpfIPc7G2iH6lN8ap2wOtB+f+fbRopM/z6th4U=; b=N1yjJhsLRr1oOenp
 F6rxBtiCnZ6z4tqI/82q2embbAi62ZD0SHVfojCEaO/xxF+4jdQVK3VxOVbu2Aqy
 7/Az9Rg0nylDjF8WCBAaZYExMOCbhCLPlq7JejCZt1uaQxZ7d8vDNCnBwaXJfHXi
 NsfZTnc+JMuZt5HkCAYsgmY3VypaRI9jh00AjldwEHSC+vXx0d4H0GGVlPDOyoP8
 MB07ftQz7UrnQVlcZiJIyuY3aUVkT0OhBDeBnR4gUbH5KLX445ypDOisP0S/C60x
 tsNBKAUtn0sGwuhjpsCyh0hqycTeZj5mQ6tarrhbzEOE9118JX+DfTnr1oNLtaUW
 JbKjHg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftkfb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:49:55 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-383ec96a7deso2321814eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 23:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797407395; x=1798012195;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lp20ykpfIPc7G2iH6lN8ap2wOtB+f+fbRopM/z6th4U=;
 b=jZFkbZLvK6QvDqImGt0Vj1dfIVvfNUMiMBdGJ3Dx1uGhTI685KtFYw80iFlkKDn2g3
 fAXbM5AblBTwPQ3BzQE7R7eaxAjDfAtDmm1S70gIY/sCafvKG5Hj7w6O+sjxEBOW/M07
 U1v1Xj/tdxQzMdegZqh9uCpLlOQfqV3HO7rabSGbDpIQUzE2rKAdYn7vppyz7Jdx1OGF
 qYNJtSdAPDOeyMx4m+GnOXZI1xo3xh1t5JfSsVpJ8KB2dz2qLT8UXc/o9jCPJpPr/AAZ
 rmT2yjdIkx2s6V4mMc6HYkQMt+H7/76MIN/eyUCRSjK1aNTRpEgLvgKVxWhgcluBnv7K
 Po1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797407395; x=1798012195;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Lp20ykpfIPc7G2iH6lN8ap2wOtB+f+fbRopM/z6th4U=;
 b=Vs0HJJ6I6XdNZY5Qhf0jKErlW3DDO7CyZNKLtdfqCztTpzEIu6tF58MMkzHbAdZFEi
 iBqvThEOavCowJuqQ49Yz+5zfr7s9vg4bmQjvn0PjodUzOx65/WdDwoKWGrb1TftNWP7
 IQMDusOwDMxJIm1I40qY/i5CwfnMe2HCdICSxaLGwm60ga50vFTgBHHm3WPCxxkarixx
 4scCjVaGmGkn5U2bM+kaIaJfV78M8Ceswa/Dldw4nWlsOxrKsfYEj/86/V9cCgDSU/8T
 /MumCEGMj3ToM6fbIW/i5ZORFPqm/5VbdUJ0kPykeih3CK8folPhWoS6CrOJ13/SW60m
 oU+w==
X-Gm-Message-State: AB4q+uHXRMRh1JRmku19c3rIk62txYNdxa3jS2oFgpuffSO1A0vlw2bW
 2emWnc9+RsxFc653SCUzilRkigAwkAtP14nVGxf9hmiVOjYEMT6A+XGwEk6r3Xmxj9CBRF8nAu9
 Io9KNXWxDU7+kU/3E5uP8ukg6vjIlnG/mJTKeYblMOP41eGG+OnHsT1D9PfQdCVrmU6vmkFaDjh
 IVU9Stbg==
X-Gm-Gg: AZFdTZcNJQzlzDNj9P/r6548uex16P8l7COoaio2suGS4z1qweTaDVC9y4EiJNJH37h
 d5ZnWtKdo5Vp7SYwTVqeFdGJQkZADqBLK8FjUKL7U+QcLPoRtxto80jkk92RPIx8FaFphR5XsuX
 ZSwqs60Q5F4TAhUD5OUGvYo02nORvLemMVfn5b/36ff9S2C5ySqYcJ5Xyw5jMaUTuv9mRQ551X8
 iIJybtSFTzHMPZVLgMbgg77YBTwpzmKdRvCr0uqdSyTJNpu60ax2Kx7mrqq7Pl8B5qyUOx46g+8
 01wFo5QIsbPVtRpssytN22Cbgwa8k4IVx4xVwwIm+lDYLG8OMaT5ObEf/woL01wqswa46gNl/wB
 O3lSPbu9c3rXq078ELf7MDO+f2HRAFT9rv5pf3Et6lNBA6RXq1uGyEmk5r/dzX5UIO9NSz5HH+x
 Gyktlk8jn0bdJ8lsj9IQ/PaN/nunBuI7D3wPBFQpWk
X-Received: by 2002:a05:7300:730c:b0:386:c666:ec45 with SMTP id
 5a478bee46e88-38a5439a104mr3039613eec.12.1797407394626; 
 Tue, 15 Dec 2026 23:49:54 -0800 (PST)
X-Received: by 2002:a05:7300:730c:b0:386:c666:ec45 with SMTP id
 5a478bee46e88-38a5439a104mr3039587eec.12.1797407394155; 
 Tue, 15 Dec 2026 23:49:54 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4d8e370csm8810703eec.24.2026.12.15.23.49.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 23:49:53 -0800 (PST)
Date: Wed, 16 Dec 2026 15:49:44 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Doug Anderson <dianders@chromium.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 linux-arm-msm <linux-arm-msm@vger.kernel.org>,
 LKML <linux-kernel@vger.kernel.org>, tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <ayJCmFoVkbBCjas_@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org>
 <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
 <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
 <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD=FV=VsGiGivASmrRVgy+8cPEZ3wHMEY1DG6rafjZQ7SVD6=w@mail.gmail.com>
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b2242a3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=6eOedpvK2aa65GcqxXkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 1SWPJ8mYnt45EivWXa_YrszThequ6a-7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX0P2AXOWK3Ldc
 mR9mbzFJSvqAt2SLHFCjziRpx9cu8s6s8481lf94M3f6+whbG0pMw7PzWod3ieWGuOdOGz3an25
 yJyPP3M42fgTR5MDhc6GRnJJm3Pi26SBjBckc1ieXFvGK4zYgPih4VyJXXBUlIEf4e3eKiiaoCT
 zoUwaq2+g4KiFm10t+jTstcwswbXhNcOxutYSceFJ0olcycy0Z42/lBcW4aDl3q/wwfZS/TV/0t
 QGTp/2KA9SCxjcejwXiAzLdBbi+zcQWwzLjOwfeyTzrtXUgW14ALjF1O0FdK7awtzS405I/CQ5C
 yTubef8ZQO/SCAgIm3PSBFu8NTNLNvmq5ELOtIRToHV7MvJW7RaCwBIGlQ9o4bsfBeDWNcmKOMd
 qZXvWkz4BEBX8if/pT0NZwYXVD74bFCYh9Uzr2jc/CMXCMza9P4TFi0mfrSVx7Q3AchBwwu+uvJ
 EnTnkf/+NmmvjA2zaRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8+t16waB1yi1
 z5scQMDvx8eXewyDzDAX2Yoym85kNHCezdOptHkuBOvTZXJxC0scKzwkqtLGWEPI+RVIce/Cn3u
 L2PDXGqv4eBug+PGdrxZZ25tZlyO5TY=
X-Proofpoint-ORIG-GUID: 1SWPJ8mYnt45EivWXa_YrszThequ6a-7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:48:55AM -0800, Doug Anderson wrote:
> Hi,
> 
> On Mon, Dec 14, 2026 at 6:31 PM yuanjiey <yuanjie.yang@oss.qualcomm.com> wrote:
> >
> > Sashiko is right, and I'll drop this patch in v2.
> >
> > I went back and checked the board schematics:
> >
> > On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
> > not by the CH7513, so the panel-edp delays directly sequence the
> > LVDS panel.
> >
> > The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
> > from Chrontel's default Boot ROM image ("CH7513A000"), so it says
> > nothing about which panel is behind the bridge.
> >
> > So v2 will just be the DT patch, using the default conservative
> > timings.
> 
> FWIW, this might be OK for a short term solution, but it means you'll
> always be booting with a WARN_ON and with very conservative timings.
> It sounded as if Sashiko was suggesting that you actually model the
> bridge chip as a driver. I haven't looked at doing this, but maybe
> it's right?

Agree, I check the schematic agagin, here we can use PANEL_SEL pins on
CH7513 to select the panel type. Different panel should own a panel
type.

> BTW: I sorta have to believe that the bridge chip has some type of
> storage on it that holds the EDID. If it didn't have this, how could
> the display resolution / display size / refresh rate / etc be correct?
> If the EDID can be programmed, it seems like you could actually put a
> proper panel ID here? Of course, then it would come down to how those
> panel IDs are allocated...
Right, the CH7513A loads its configuration from an  Boot ROM.
Once the firmware is flashed, the ROM holds a table of panel types
(LVDS format, timings, power sequence and an EDID for each of them),
and one entry is selected by the PANEL_SEL[4:0] pins when the chip
comes out of reset.

On the Advantech SOM-6820 the CH7513A is not connected to any I2C bus
by default (the resistors on its I2C lines are not fitted), so the ROM
cannot be reprogrammed from the host. The only knob we have is the
PANEL_SEL pins, which are wired to SoC GPIOs, and that is what the
driver uses to select the panel type.

The EDIDs in the stock firmware also use the generic Chrontel vendor
ID rather than a real panel ID, so edp-panel cannot tell which panel is
actually connected. so I think should described panel explicitly behind the bridge.

Thanks,
Yuanjie


> -Doug
