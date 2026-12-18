Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC149606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Je4X992/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vl6Zihk2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C93310E604;
	Fri, 18 Dec 2026 11:28:17 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EEC4310E604
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:28:05 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7PtfN2852081
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XZpQTYwcs8RYc8MlNhCHszE0h/RhuYTWybPuNF6QrjI=; b=Je4X992/fuweU8Pc
 6SukcNSrhKxYeHyM1CoNZMugrtK1+DI/wccUVMjyC4QbYF/gSzE6g9Xe4BrTFrha
 vFIJE/MIoNabWq7swRhGjOYw5sodPoBJcuJSAbK7G8cvpzxFDLINzKP1lTnXCxWb
 RyZpslg1EzqD7X0ejDW7dgm7p8ZYw4Ro34RxHC0t0YHWKGQJWuhpbeQ+17p6dTkG
 2oDzPt46wswy+YWIqQ6q/qYBJfuFvLzFD1mUQqx89rMt/ncl9jO6hiTwA64ISjRK
 irHH5Gw37/5hu76MvcngvuPsNP0wgFEu29+tNq+K5Jsxxy/iEbbHlgU/Z3zHA3JL
 sHTaGg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb96ax-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:28:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f26dd2165so593035585a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797593284; x=1798198084;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XZpQTYwcs8RYc8MlNhCHszE0h/RhuYTWybPuNF6QrjI=;
 b=Vl6Zihk2bmTt49RvruTK6kQnSU8w11QGFVHl8JDkCIOSdhbfNhcJvZdXVh3Y5EOnBb
 mcdHXaykXAxDgLKd5kfSNbTWaF/HhDTtvPmh219wJdCAGNcPEepEnPulbGLKUYzfFBo2
 I8NEIbeF1tWaYrMm3dllL+cHeTtS5MUyowJXUsWmwunC+3SKz3yU1k00AACpCGzavVgf
 rwjTVzgnxTbK58TxiXp+fYcXWhZBM470mj+6FJXd4F+ftBjCW1h9xuy8DWZanvIMB7ik
 E0hoQlPqQr6e8mOmUeKZaz+hwE9b48S3b+VhKCyZcuqApk70D2B7FsAiTMRnBnfvTFtn
 pXVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593284; x=1798198084;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XZpQTYwcs8RYc8MlNhCHszE0h/RhuYTWybPuNF6QrjI=;
 b=pf9tl5eWe7uDg80YcFmcjGk2fhwRgW9CrBTSMbJz3Z6I5AlidU0eojZxfYohFnK65/
 /Lp5Mzb+u5vHqYVOHILfLjeSH7o9efLeTn7fCvXRJ8rWsKwbI7VIdqDL32U4l6ayhYge
 lDzArybkCre6TffVt3w6SVk3cfdrjjVVcNhDWdyCtaKWRBVo2gUWhlNlkuEdLySAAN/J
 zuoZdOO0SnVSsABtfjnsymOeFXj0AKCcXLKq3l5+EAl7JgyhxBDtAVVBC4p0nu/SWxuH
 bwULgLVFZhOAWqVr1YmbF7ha5IPSYEet2bEdS0ImZu1/gX2E9Ye5MLU15cb6FkvpGzQS
 dsgw==
X-Forwarded-Encrypted: i=1;
 AL+hErE9O3R7deE3UOBrlcDsefHwmq7m0GBAyxDkYyb/BZHgOtBeddp9j4hl2MDk2aBci37mva5+1HPRYnA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGWUwaERiJqa1DQGiFwMmDAcWxiwkOWl3Yh4MVXpwcEbQIu66nX
 cQKPOcm67N4YIwZhVHZ3waNHQb7TEHZTabQpNsjRxbwQoM8eH5uRGKFtYfS2Kmb/UIdGJLcWTAa
 beodwhc7z2rcxJdJnIgQY39t0R/Y9sgWtHilFfMGgqNm4hpfIo39OioGXKpQ0H3wgn/8ZdiA=
X-Gm-Gg: AZFdTZfPEb6TwyrO2YtPHuWj6XMbaB/l3sAvDitxJtbRX/yQ0cAZuLCHJxNz3wNp5UT
 L1ot4n68v85uuQPU1bjmASsEFmcS14EvAgO3JNvkydHG4OkwY1BCniZ0KGqF44GqdOuLnCv/bHR
 D1Pdsy5uH108CaJkgNWfopEV6hs6YHYNAO1zed6oXb2IE4+BndDc50gvs5iVhwvmoSp88zLqg1x
 UzKGG3qJPSMkd3cJEtZEeud9H1OdE4gsaMHZe8IAYVTmwe17LpArPXt6xEjAoPCPVYzAmlWa7V2
 YsmwcZ10ik0Yi4Mf9t3b1hIXLrg9DodiWcDMiKnsV8amGoFY88vncgrvabINrArDx3fGi8gedHu
 b3hVhL8VTJXR8CM1PqO4Ja2zu+wj2T6p00P4EoZpcsfxiy87B0gCHOF9Lv2aANLs2m81zrgkyNs
 ijNtVDl3b2j6VXK/M1NECh+N5/eKln4otqicKSMUDrsgDku67AulPJ/zBJDE9rOw7UmoPY8R/Z
X-Received: by 2002:a05:620a:6310:20b0:94c:b515:e1a7 with SMTP id
 af79cd13be357-94f12f858d5mr703112885a.46.1797593284119; 
 Fri, 18 Dec 2026 03:28:04 -0800 (PST)
X-Received: by 2002:a05:620a:6310:20b0:94c:b515:e1a7 with SMTP id
 af79cd13be357-94f12f858d5mr703109485a.46.1797593283579; 
 Fri, 18 Dec 2026 03:28:03 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5403f22a2sm2405972e87.21.2026.12.18.03.28.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:28:02 -0800 (PST)
Date: Fri, 18 Dec 2026 13:28:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com
Subject: Re: [PATCH 1/2] dt-bindings: display: panel: add optional wled-supply
Message-ID: <j3q4pakpe3aohg2tmovzeai23363vp2iakyujzbdefzj6emz75@k3yccf6hzxno>
References: <20260929-wled-supply-series-v1-0-75d0a83b4b00@oss.qualcomm.com>
 <20260929-wled-supply-series-v1-1-75d0a83b4b00@oss.qualcomm.com>
 <20261001-private-wooden-chachalaca-51aa57@quoll>
 <997cefa0-384c-466f-b318-077939946768@kernel.org>
 <cebrka4ya7u32ntiya42yx4txa3uryf5k2di234zm4enz3a6vy@xhily6qqmevo>
 <1cd249d8-0a26-45e4-8263-dd4a120fc89e@oss.qualcomm.com>
 <54da53e6-66db-4357-a00d-da27fb936117@linaro.org>
 <a3f1a0da-039f-43be-89a3-ecb5df28bc1d@oss.qualcomm.com>
 <494411c7-cf0f-4c43-9716-14fa5dc42a8a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <494411c7-cf0f-4c43-9716-14fa5dc42a8a@oss.qualcomm.com>
X-Proofpoint-GUID: kTElALJZr9unMiXpepWyIBn5WveHg_JQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXx2PWwAbrvDLs
 reNCY434LEHp9lOVmTbbUJahZnWwvzto21v2WfVbT0A9LzKKqCqZ8TAmIYu7JiiXanevqZrzCQ2
 K5BefTGiCjQkM7HrJvnTwLTErvGK+SE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX639eMCMpR9p+
 cN51cWQpW2Z5cFGFDA9kEQjmAL5fTed7U3lS+fRspuE2z1VzffcKG5VgH4SYdonwhofCmlG8B6i
 S1iVBpsZ3KEEak+uMb5fz7mv7ggqqLCVsnM9WC5rv4DorxAPGxGA73CtgzmdaH7bqPmJv/0T9QU
 W0teDz22tPMmFI23ls2hnCOdP9m0Zq7EvfGa9oBxd2QDmz8NKsWeOo5N5vFG2xWDaDdhiDL9jWP
 unXcbMG5+Xzj38/PSUzAEG4Tzr7VVd6ZlgFYbUaUeg5QX7z4t9K3ENji9v+UHukE26bvR/04i9A
 yz4ymzPFqGMQ9UScDlCzDyZCqX08bTmd0W6QHnnY/CyPeCxGKN4KZi86bt5G0DY2IND5EErbaYR
 cnYmcU/RFiB0olz2hZ4IuHZRfd7uoDYXyfGpj08ZtxAC7KwvYtwmrxGt+AHNTX8jjkORRQMSjtg
 OdwppIRsNKVUxbZkayw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2518c4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=5_7aImml_y_2oAff7DkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: kTElALJZr9unMiXpepWyIBn5WveHg_JQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045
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

On Sat, Oct 17, 2026 at 11:57:42PM +0530, Arpit Saini wrote:
> 
> 
> On 10/6/2026 7:52 PM, Arpit Saini wrote:
> > 
> > 
> > On 10/2/2026 1:52 PM, Neil Armstrong wrote:
> >> On 10/1/26 20:09, Arpit Saini wrote:
> >>>
> >>>
> >>> On 10/1/2026 3:25 PM, Dmitry Baryshkov wrote:
> >>>> On Thu, Oct 01, 2026 at 08:57:52AM +0200, Krzysztof Kozlowski wrote:
> >>>>> On 01/10/2026 08:55, Krzysztof Kozlowski wrote:
> >>>>>> On Tue, Sep 29, 2026 at 06:42:20PM +0530, Arpit Saini wrote:
> >>>>>>> Some boards drive the ILI7807S panel's backlight from an external
> >>>>>>> WLED driver whose enable input is wired to a GPIO, typically modeled
> >>>>>>> as a fixed regulator (e.g. vreg_wled).
> >>>>>>
> >>>>>> You describe something else. What's fixed regulator should not matter
> >>>>>> here. Which pin is it in ILI7807S?
> >>>>>>
> >>>>>> It seems you just want to represent GPIO with a regulator. This is just
> >>>>>> confusing and typical downstream workaround.
> >>>>>
> >>>>> What's more, you basically REVERT the review YOU RECEIVED in v1. Really,
> >>>>> just sneak the same stuff 3 months after like the review never happened.
> >>>>>
> >>>>> NAK
> >>>>
> >>>> After discussing this offline with Krzysztof. It's not a supply (my
> >>>> fault), it's an LCD driver. So, the best way to handle your displaycard
> >>>> seems to add a gpio-backlight, reference it from the panel and then in
> >>>> the driver check for the backlight's max_brightness level. If it's 1,
> >>>> then you have to send extra DCS commands to control PWM. If it's
> >>>> higher, use normal backlight class controls.
> >>>>
> >>>
> >>> Hi Dmitry, Krzysztof
> >>>
> >>> I have a few clarifying questions regarding the proposed approach. Please let me know if I've misunderstood anything.
> >>>      panel_backlight: backlight {
> >>>        compatible = "gpio-backlight";
> >>>        gpios = <&tlmm 91 GPIO_ACTIVE_HIGH>;
> >>>        default-on;
> >>>    };
> >>>
> >>> 1) Adding gpio-backlight and check for max_brightness level if its 1,
> >>>
> >>>     If we model LCD_BKLT_EN using gpio-backlight, the backlight device effectively exposes only on/off control (max_brightness = 1),
> >>>     we can't support the full range of brightness i.e 0 to 16383 (0x3FFF)
> >>>
> >>> 2) Adding gpio-backlight and based upon max_brightness level of 1 , are you suggesting to register another
> >>>     backlight device that can actually drive DCS brightness. In that case we can actually have the MIPI DCS controlled brightness
> >>>
> >>>     If so, wouldn't that result in two backlight devices associated with the same panel:
> >>>
> >>>      gpio-backlight device for enable/disable
> >>>      panel backlight device for DCS brightness control
> >>>       Is that the expected design?
> >>
> >> It's a great question because there's a large variety of how backlight is
> >> implemented, and some panels can drive a PWM to an actually backlight controller
> >> which uses external pwm. In this case we should model the backlight IC as
> >> backlight driver with only 1 or 0 capability and use the DCS to program
> >> the PWM.
> >>
> >> So it leads exactly to your issue. So perhaps one way would be to either:
> >> - call into the gpio-backlight from the DCS callback, we may need to fix some locking issues
> >> - add way to "link" backlight devices so the backlight value can be propagated
> >>
> >>
> >> In any case the problem remains that both backlight devices will be exposed
> >> to userspace, which we don't want. So additional changes will be needed.
> >>
> >>>
> >>> 3) I previously tried modeling LCD_BKLT_EN using pinctrl states (panel_bl_en / panel_bl_suspend)
> >>>     for the enable GPIO itself. However, Dmitry suggested modeling it as a regulator instead:
> >>>
> >>>     Link : https://lore.kernel.org/all/qkhgg5x67sijiialucvzac275zhpjrtt47a4udjpyzmgvilut5@dcrslq3ai7mc/
> >>>
> >>> 4) Modeled optional regulator wled-supply: a regulator that only gates the external backlight driver chip's power/enable,
> >>>     with DCS remaining the sole brightness path in this current patch , the panel-himax-hx83121a.c does exactly the same.
> >>>         Would this can be the preferred modeling for such panels?
> > 
> > Hi Neil,
> > 
> > Could you please help me understand why we cannot model the external WLED enable path similarly to panel-himax-hx83121a.c using an optional bl_supply?
> > 
> > In our case, this supply would only enable or disable the external WLED driver through LCD_BKLT_EN/GPIO91,
> > while the panel’s existing MIPI DCS backlight would continue to control the brightness.
> > 
> > This approach would also avoid exposing a second backlight device to userspace. Would this be an acceptable way to model the ILI7807S panel?
> > 
> > Thanks,
> > Arpit
> 
> Hi Dmitry, Krzysztof, Neil,
> 
> Could you please clarify why we cannot model the ILI7807S backlight similarly to the approach used in panel-himax-hx83121a.c?
> 
> Reference:
> https://lore.kernel.org/all/20260608162622.403713-3-zhengxingda@iscas.ac.cn/

To point out, the quoted patch handles bl supply from the backlight
update code.

> Our hardware has a similar split-control arrangement:
> 
> - The panel driver controls brightness through MIPI DCS commands.
> - An external WLED driver powers the panel backlight LEDs.
> - LCD_BKLT_EN / GPIO91 only enables or disables the external WLED driver.
> - No separate backlight device is required for brightness control.
> 
> Therefore, could LCD_BKLT_EN be modeled as an optional bl-supply, 
> with the panel driver enabling or disabling it while continuing to use DCS for brightness?

Having in mind the panels which support switching between PWM, current
control and hybrid modes (I don't know if this panel can do it, just
generalising), I think defining WLED as an external supply makes sense.

> 
> This would also avoid exposing a second backlight device to userspace. 
> 
> If this approach is not suitable, could you please clarify what differs from the accepted panel-himax-hx83121a.c model,
> and advise on the preferred way to represent it ?


-- 
With best wishes
Dmitry
