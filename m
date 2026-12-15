Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DAF606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 02:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPv2Bnto;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqlMjR72
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBAAC89FEA;
	Tue, 15 Dec 2026 02:32:08 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C68B10E567
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:31:57 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEN6QOQ732651
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=; b=RPv2Bnto/Hf4qVLa
 pKKstI+0L6QZZ+l+eCnR0zJVofU/szCAQH3H7lXF434Z9+ZdUk9aj6UJmCtTK6mg
 gaLnXoRUNOAiEKG8atzs8OlbWc5QaXi77HL/kDEEx1j9kHY45QcwRlq6WveJIOI3
 XOFO6+FV2QGQ3xd2LQ+oJQ3I2Qyz2tiNsz2qmLsBZdN5tMZXTrpL2aC8S1pjsnAo
 48qWsDUf1gU9ke+eNf++4tPFl5jpleBw9gsRYfGNcWPmUUf8tJGo/v26dvTgcA0H
 fm0G1cyjzRE0/OI+avpyrWOIxueTuRtQYoQ1wbbaYsdY10zE+/MZu89HytT1RAex
 60hzvQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kue3y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:31:56 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b620482f7dso154784c88.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797301915; x=1797906715;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
 b=iqlMjR72UWw5w6RV99/L4MyoWXR9QfUORdLnQoVjzYUuwAsQkVaXkFxh/ssyEDVe1P
 fU0vqk/4+ma6u9NFq19JCgkjlgj+5XklhmYH3hkUPT+d4HjNHw24Jj4TQTqC5QrjUyco
 1mRcngR/yrjwDx4VyLSXt+X2SlCx6LO0GdX1G5GMXs8pihagtUVYczTM6gjH48JzDVPP
 T1s4I2ymgF5UTJoge/tP08YaTEWCIqgweRoikoSvHX1IeJ5wuewfX0oq/Xded6wMsdCE
 OTI+8uYxlrGXQ4fYVOE+lFhY0sAFx656mDgUefxlI3p2mFJqu/+YW3mbcuVPVPSOQyFJ
 L1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797301915; x=1797906715;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1UcEuAVQ+iRPgv2n0klEM8BYwD/NIxRTvi7VCv0silc=;
 b=ZpL+L2TZhRbrw4UOSVzNUbv6akQpx76nr4tDd5pdvQxF0vOgmWlcxMAhehosl+mHp4
 n4CPG0/QZ7T1QTN9UyrvymtGssRUUmk6UMpRIHSN4m2tnoo9zrE8E3wsLiL8+8dTEk0I
 sH4B3kJh8o4pKmNKfsg3V5fq1UPuy8FoRS1Ja+1hHrfchbrc5zt4F0E6UK8XuQLmkIeB
 hHcGo1F+4/o4lQIgNU23b2boCxCQaNN/YXdTMH159GCJP049VgZEg2us/bh78xSbGKWY
 ihV93vSj0Mq1ZFk4OQpJw4fSzCPTMiKh/4oHMz0+955k/+K07eUnpuMUw6auxb0sudd/
 RGLA==
X-Gm-Message-State: APuU4Z9QpcK8wv0ivBTH0G+bJc4sLD2/qXf/zY75tQSTSQTOdSrh2DlF
 B0pZVHq+DwGDL0zWX0vIw6hu0L1ZfS0R+Yv33u9PBW8Pu1HIImAkqpuGrsX2kPDFAtreflz2nlp
 DgLaF0WB2NB+BAmTCyYJnjzanYuEsGxieYNX9vrlU/Io/8PABgIQ+9JtzUc7ZDxQD3ChjQaA=
X-Gm-Gg: AZFdTZejnUIoBeIaAULJPFhPaPoj7VM3ABk+ug5vA1Uk2Hkb0pCWwTcD6frsdBhLZDr
 eeb/7xO+q3eeC6ndspsxRehhd78rAsY8LMsrJKijeTEWHM8B3TrDUjd+Bv5Rf1heO2sIDqfvBMG
 GhEtN1Adio0miFLc/nt/AWj4JvGabGbPbqUama4pEzjHhWhClblz+XeM3/MPWcRj+Mtz49BIjSP
 x8T9ox0t/tJB/BGsV6kJkZlVYgaQh2Xa5cNo+cfB7+QTaErTdIucJg2wEa+Rjm4xhMlXSk2UFkp
 j1RH9TEj48VshuhmZ8nx+8FV25Qa56zmF3PaeUHHvsOghn8Y266lGzUMUgoHwskpnu/hcKrpZUO
 qAsuFOywKnV9pyZEdREjV7V5icflWeab0pB7bXNgmtHNNhUEatyeaecJhmYx8ahF7ZPYRnTd3mI
 oFKZufF+oUxw/Axjm8WpZQN3cXJPwPuRd68xY+yi9U
X-Received: by 2002:a05:7022:b048:10b0:14a:a6dc:9cbf with SMTP id
 a92af1059eb24-1b785eda756mr103555c88.4.1797301915076; 
 Mon, 14 Dec 2026 18:31:55 -0800 (PST)
X-Received: by 2002:a05:7022:b048:10b0:14a:a6dc:9cbf with SMTP id
 a92af1059eb24-1b785eda756mr103519c88.4.1797301914454; 
 Mon, 14 Dec 2026 18:31:54 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78418aec6sm1018078c88.4.2026.12.14.18.31.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 18:31:54 -0800 (PST)
Date: Tue, 15 Dec 2026 10:31:45 +0800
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
Message-ID: <ayCmkRXcF4jux2Xw@YUANJIEY2.ap.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
 <sashiko-outbox-267975@kernel.org>
 <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfX3qs8uJqI09pJ
 i918TL4QvoPrZCzUO0ipJlVtQr/7D7r+2r62Q420vA4TJyXFWnllQFabHCDYxMlldoC/wNNuO3T
 13VbaoGcdyjmsNmH9/+xkzW8bi0YT9R4HEreRtafbHSV+ILn68mtMPCynkrWPeiSbsEl5O0bEde
 lM3gQ8epqv4Ncc9WDb61+tbJFtzoAi2HDWzs8Il1zdhNT2jiEPaKqLIdKnXH0pGbfsqPMJBe0Eg
 UPgrGrm9LUnhNfaw9hoYIS/9AqQEDDi2bM32p7+jJkzGZOhZFXSYmuyujIcxY57s/DmIMHDpaP2
 InWM//9aS0+alk47+ajtl/7eiG7FH7w92NELMSPoHNpeNXHiFc0QyOZa6jJb5KVJZOVCM5jwn1F
 7VFYedluTil1Ztz+3axUtOSbERuWrZveiCvPLLAMPp2rGc3QTYpvORgv2QjvfcrIDxswjCJHK8/
 uxshGhVia8coZXrRgfA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20a69c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=usIGo5EwvzM0Fc1mLfMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 6Zz50vVG0cp4aLCXLxPuZy5ctTfWeAGC
X-Proofpoint-ORIG-GUID: 6Zz50vVG0cp4aLCXLxPuZy5ctTfWeAGC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwOSBTYWx0ZWRfX5o8IN2e74HME
 XXZ6LTx7LduwYFNO1VZrgUoW+uj5ZUkIbdIR4ANV0CwYSzxblTzRIjlPR4OYvlHRL23opvIINqA
 DsScDT68lOM0kWhS1URhnFvutvSJPAM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150009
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:23:16AM -0800, Doug Anderson wrote:
> Hi,
> 
> On Sun, Dec 13, 2026 at 11:25 PM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
> >   hardcoded short delays
> > --
> >
> > commit bf94fb289dd351d9e94c40399230f806b7c71166
> > Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> >
> > drm/panel-edp: Add Chrontel CH7513
> >
> > This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
> > (panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
> > delay_200_500_e50 timing profile.
> >
> > > diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
> > > index 66bef06f2c5e3..26c288af9ee9b 100644
> > > --- a/drivers/gpu/drm/panel/panel-edp.c
> > > +++ b/drivers/gpu/drm/panel/panel-edp.c
> > > @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] = {
> > >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
> > >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
> > >
> > > +     EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),
> >
> > [Severity: Medium]
> > Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
> > with hardcoded short delays?
> >
> > find_edp_panel() falls back to matching panel_id alone, so every CH7513
> > reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
> > unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
> > desc->delay struct, wiping out DT HPD delay properties as well.
> >
> > Because CH7513 can drive arbitrary downstream LVDS panels that routinely
> > require longer sequencing delays (for example 200 ms enable, 110 ms
> > disable, and 1000 ms unprepare), forcing these short timings can cause
> > visual glitches, power-off display flash, or failed power-cycle recovery.
> >
> > The commit message also calls delay_200_500_e50 "the generic delays",
> > but it is one of the shortest panel-specific presets rather than the
> > driver's generic fallback in panel_edp_set_conservative_timings().
> >
> > Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
> > driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
> > and panel each enforce their own power-sequencing constraints.
> >
> > --
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=1
> 
> While I haven't dug into all the details of your bridge chip,
> Sashiko's review here seems sensible. If you believe Sashiko is
> incorrect, please let us know.

Sashiko is right, and I'll drop this patch in v2.

I went back and checked the board schematics:

On this SoM, panel VDD and backlight enable are driven by SoC GPIOs,
not by the CH7513, so the panel-edp delays directly sequence the
LVDS panel.

The "CHR 0x408c" ID is not really tied to the chip. It is the EDID
from Chrontel's default Boot ROM image ("CH7513A000"), so it says
nothing about which panel is behind the bridge.

So v2 will just be the DT patch, using the default conservative
timings.

Thanks,
Yuanjie


> -Doug
