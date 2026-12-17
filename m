Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C829606A6B5
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 17:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WElacHBw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KC+t/cDU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB13410EF8F;
	Thu, 17 Dec 2026 17:14:49 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F58F10EF8F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:14:38 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8iFV4074245
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:14:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=6CIGBI8ZSvnEviWWlsHOR/7w
 XDxQ2zRMi7V54ctenjw=; b=WElacHBw4RWwbi+AV6Zl70t5CBUXJaleg+R4jQ6m
 fBQ4uFFy8cRzhWS31ezQJ2zZY+q7pjFRPth0GVbIs6wI6d1/UEfyWF6pWs0zUFW3
 AQxTEVNiocSzO7pNNXpfsjyaNTs53Lb5UNyafbfdxdBD4a2gih0H269GNBwmsaK6
 ms+Z+O5svg1n2m36Ggtzaq+rPxZ6daCi4dI9agRj8RNVSYdvfaYDfB4hIWBugXZk
 mxslmXe99wlAPUv6bi+K3WFJe+93Z/bEa/w0p6xrqnyeO5T2AWqBpZmucMJiW6b1
 AvwIzR7jJ7HZ9nxJUobHQLeujaKUmC63k04I7khoXg4MWw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq68nqh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:14:37 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7dd75cad546so91995137.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797527677; x=1798132477;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
 b=KC+t/cDUMzyIDHGuMBvlwLpkFObetkTeo2/ObsiI/pcNsdOixNjUYW0SFUUg7i7ZNM
 Ezw5zVyWpXg06KmOw3WXONC6XbUsUPYUtI37r2bYRlj2PXbFcIV2mB1i8+0Go5bz4KNo
 8EASW6zWKWJxRgZWVwMarniuJgqmegSazp4l19bpxJpq5gtVbDCFC1q2EZ2P5Ws64xXO
 ZHE3G5ysdyGsS1j0plVgvS/MHGz7NEQRmwAulM2JDFpxViUKdRLGiHBnKoNR4njP8Hlv
 nudZAFocwR9QMfawzvjwnnTvhyGb9fBTPzs6oc82q9/hF45rs6zoZFg2e9PBBb4FsWp0
 qEig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797527677; x=1798132477;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6CIGBI8ZSvnEviWWlsHOR/7wXDxQ2zRMi7V54ctenjw=;
 b=X6Gg+9+0e1qqJPrB2X3/Bvlk9wZNgwgFBC+JIbN6v2Z45HNPvQpifZuvcyFJKiNskb
 s4EjJNxViE2+oyWOMTVkK2+YQ0xVLxO5mFy3pYjnYMS+vp/WOZoqzyHfLH0sWWkGUTbY
 AYzjMpfOCTDWl7g88MlaQktb+r39AvsldUdfK9LZOPYtTfUpDJOgbTZuVJoLaXkr49Vq
 DZHri36WFkWiaqcVvupWjrY24LmBsOcTQ2XXMveML4GHY0Tz1ZYuc06oJuMk69tTD92U
 9TdSXPWNSATDgVHbCDtO9skURhFg3Gd5qiaek4sUXGyfE6gn9FhUxik5sUXicTwY19O2
 3OpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGNEYqjtkewKmnLjuL9rOF1GDs7tqxy2OILAuUg4DqtUwYuTUbMIH94+dPVjUrpK2xnw6bJjOH6nt0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHL/07LKvugVBPxnz9siGG4DW7CHRlWNUEIyCi3USstNo1h8PZ8
 me6W61nNId5VJVbZ8ud1gxZZ8fNehSsBImSz2HgeBJsIwvR5n1MNWlqNtMIwOyh6vC4EZurcpIX
 ShRPybVPXZJeJOoRb8240E26Fzo+2OMYOiHe80dUNCU9ds2qTNSWDqrP+3Xk1xamZAks6mxU=
X-Gm-Gg: AZFdTZe9f/JE0KXHJKlR2gkvDy4DSteqr0ULOTYae/SookIRmwy9U64JsC49heVrXPo
 Nh070RvEVvTyTpqpksInCpZsMqjwOPNiJfwyocgTeBoGROqZq3W3+24ryEDaNmDQ/Tl2Us+W6Le
 ZUbIVDM4XR3aBp/yCPkAmqucjUOrPcZG1x5adc1m0gqvt2DTgTUc5f2WccyAIAv85pcKzANQnpq
 QrBbeFcTScs/YXE6m0VPge2HhxOfDOrq702+qq+Qn0Swei8wLiV7i972TQf5hElNmkHnmz/Nu2e
 bwz7uugBMKSFQNfcSuC2vM/LrrlO2CuNk6kGuNJCZNdHVMkLYK0bM4c8UFIMX0i1++rSv/551f1
 1a2cfa00z+Sx/UzFn207RKAD+e9o8dCKSLNhWhUou7COKR6Zbu40sDOAQbYjmssUn391jHWoLUN
 fmEz67Yz+Mip2DKuYRQyyx6/61F1Ic+dRfsYNhzDIERU0D/RBhkh5djLvsfZif3PsCEV4sNp8b
X-Received: by 2002:a05:6102:160f:b0:7cc:26e4:1943 with SMTP id
 ada2fe7eead31-7dd6c35d5aamr1289661137.28.1797527676524; 
 Thu, 17 Dec 2026 09:14:36 -0800 (PST)
X-Received: by 2002:a05:6102:160f:b0:7cc:26e4:1943 with SMTP id
 ada2fe7eead31-7dd6c35d5aamr1289618137.28.1797527675984; 
 Thu, 17 Dec 2026 09:14:35 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54040c243sm1890826e87.49.2026.12.17.09.14.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 09:14:34 -0800 (PST)
Date: Thu, 17 Dec 2026 19:14:32 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
Message-ID: <zt3mw7jbke74tocjzylqgdkvbov5usmdumucll5a4d6p3edm4m@2dvfnuhb6mma>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
 <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <904d5a6e-4426-4046-8062-fef9d50a613e@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX9JRXnT8othLL
 J7iQoI1TfDT7tv1PZu/h7AhzXNo1Q2jDruc0tcs6v+TDt+0wmjrGfI3WKtiEmX+mPLJc+6fUtaA
 QYHUhH1Ve4iWnrMw1ze7Lpaj1rmiKXPyiPmJexLRqzMgk+fk1myhJJJK3v8+YQqGCqMTE8PYNH7
 JpDZv9kuROfgWZRMR6KvWDQTtB/8O77pwuwwsgcdirP0yUX+W37LNzFDOTkNygMHDt38tBucPg3
 4ehCETGL4s3fVR8ZhRzrs5/mbh3BJ3frS6RIK4foO1bpXQHUO/0hsSNWwRbNrC5yC0E/COhKGut
 6x99jC21Jeej2iuanE+eUGdHgn5cYxhD9x9VnBy0BN9bWftU2i5jUCexap/2yHYbwieU8MXJEvb
 O9HUjNLmr121PbgAisx8/usJXnLEhkNh16XYXhlOwHteP7R4ErXC4Bwj/P/Ilre+S53a3eW7CSc
 /uWzRZ1UBtXioh9Qtrw==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24187d cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=sKsJ-oiULDWIsQfQewEA:9 a=CjuIK1q_8ugA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX5aw2otwu+KF2
 ZGA/xt8yNxVgxREsVX+8ZoV9GdFV6Hv7HXiqjuECHJIA4OsIgCCyjZiPVo3kKPZ1v7o8aJPsYsO
 nX1miN+er/BjDDk+mlPa9XAuteyGESc=
X-Proofpoint-ORIG-GUID: xiU19hXpHU1tsQyj7n_3h4XmJ0Gpg0wj
X-Proofpoint-GUID: xiU19hXpHU1tsQyj7n_3h4XmJ0Gpg0wj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170068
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:00:39PM +0100, Konrad Dybcio wrote:
> On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> > The SLPI fastrpc node has a single compute bank with session ID 0 and
> > no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> > That stream is owned by the hypervisor and only reaches memory assigned
> > to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> > fault that resets the SoC.
> > 
> > The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> > IDs 1-3, the same layout as later SoCs. Describe them instead.
> > 
> > This depends on the fastrpc driver placing SDM845 SLPI session buffers
> > in their session ID window.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> > Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
> > their SID window"). Please merge this only after it has landed.
> > ---
> >  arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
> >  1 file changed, 15 insertions(+), 2 deletions(-)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > index 97897dd1ecf8..f08ec998da3f 100644
> > --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
> > @@ -3525,9 +3525,22 @@ fastrpc {
> >  					#address-cells = <1>;
> >  					#size-cells = <0>;
> >  
> > -					compute-cb@0 {
> > +					compute-cb@1 {
> >  						compatible = "qcom,fastrpc-compute-cb";
> > -						reg = <0>;
> > +						reg = <1>;
> > +						iommus = <&apps_smmu 0x7a1 0x0>;
> 
> no dma-coherent?

No, SDM845 wasn't dma-coherent.

-- 
With best wishes
Dmitry
