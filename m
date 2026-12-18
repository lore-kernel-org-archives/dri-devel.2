Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3052D606A681
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DU7YBUFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gcUweysx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DA6310E351;
	Fri, 18 Dec 2026 03:05:47 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9EB310E351
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:05:35 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI0EoIC850328
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=4ZIVyzu7vZKXVl9Qo6E8GPEJ
 fAazA7ZFzLQDg8iL03w=; b=DU7YBUFLB19c0slZ2UrkEDP3W33KFFU++BisJe3g
 g4jfG8WThmgX7/ZT43sFwi88nzP0wA/NAsvHu3OY3kESDFh/q4jGGZrWrdSZBNhz
 ljylUN6AYjDH0kvtPWKOpHsG8h16kCCupcKFJqqfHUt7/fW5mL7GCanTAtkNM82h
 Lbc/ByUFVuweWPujpLOqeCOZRSOm9hO3p9Ggl0Ibx6g5uAc6t0chZ4DzxlR7JpHa
 rVYvsl6GA4darKFh6O+A0Vc/nDRlsF1NvE2psBFyPDwUPJDTpcxanNlRhPl8gSKi
 y9sOU4eBH6bQVArHGe/d0JuVIT6PkydY12kYtKoPVCEvxQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a0fhu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:05:35 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94e09c4d687so272443285a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797563134; x=1798167934;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
 b=gcUweysxZ7exjdxfNChONa+jZenImxiHo62GOEU3YvhJpRPWD5dphjqqXmza2qKiKD
 VkoD6Mi8AljKe7nvwLeIqYulC5nsfr56eGpsX4ePRTSuL0d5Nlp7bRQUQ3D5NbxmpgKJ
 rptlDXcPuYGUcMB6G/glt6Yq2geiCwcvQYYsBrplg/8KIwoVh887A0Wvyn7Gm+AsfJYi
 MlHoDOEgVuI31fuLPO3Dc4Dbh5UvQtV/MHmmFjzHmVKpkMN8Z4PCnh7Mpp2YzzojG30t
 gGlVvEkli65zjgJpb/LuVjJcokjoxNZV+kOzj/AQHRB8ixJWzwdlVp0k4UJJo3NjjBSB
 UoDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797563134; x=1798167934;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4ZIVyzu7vZKXVl9Qo6E8GPEJfAazA7ZFzLQDg8iL03w=;
 b=xfHvWJ5R/cPV1/2C+x/kda8JGZHhy7NYSBLh2wJAvidHpr1wj+bxsuAnfQHigV8i4Q
 Nc697CYZAVYg+JCgLyoWz4CeFIIGEaxRdnj6G4gfKpAHuZOHrH4NziIRERQvxc6prMLg
 hrBqeyS1ruPA89fGIf/7GE1X90pua3no50Y5dmKsOK4v/EWUF/4tDlFX4HpgkPeDdTXX
 A/f6XxI+TH0TTHGrEKCtsJoCs2RqOjmBK7aWKG/XXKA5er1woCxxS+r823bstkvfCZM4
 tyFqkilvIcZKj3HM+0snrDd+pVePUfSdp4/U0ZZpTeIcMLqoOMmrPszTEAnEZ/utaM2o
 nWTg==
X-Forwarded-Encrypted: i=1;
 AL+hErEdP36XiqLbSM1X399V4bk0Az49S3d5cRdq/wjr6BpYiBSJnu2BgD7QxCHlk4Tp/pQMHs3wbLYgaA8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uErc+pcoqyY+rj7en7buJtfFfMVFQk3YtyKXVLiQ0lO0UKF6Srn
 JpTsZOc2XYre1+xoKPL18oOefgh/W4SZu5WMdBD8l+4xdpCNlyYCGbVc1G5Ib8qJ86VKRPV5YAV
 Pz0V6CVBySqY/67iYfhz2txF6+8m0UvS8hsp2j1eTOVhgBiwpbm60ItBXNhvtN+oyjtpIOn8=
X-Gm-Gg: AZFdTZcP/PkUcaOPcwPo1RPYi4SVndfOxFqCQUmglz5UwvGE//5wQ1SUYuuwuVW5PD4
 cAYCWSCPw4Lkk19fYxGw293mxK3z+AjPDfR2rBPBTinnGShFFvOEEQ1TbT6xQi66tlEfnQzXOci
 YRjRuB8v96sSbVJN0gm/etW3EhsKf3apdPotG2IfPkOm4wrSMHMUIBSOIKuE0NrRko4HimOOEla
 rtUzH/8Gti5++ICC5Nfd4m8m+SMgdpuq5PSarjEnn73OOeD25/K4XtycSNE2RplJ7URpDDOu3pi
 anPEb1OTT9aiZ3nG1uBNepcg4HnsdmFKMXgYEXJtvh/iPB0vnRD4QQO4iYXhJ2fEXk0pFZ7r/vY
 J3mns/r5CPHkhReBThFuiowDoTUgq2ZHYUDiOVMtTIHm6yVo9myn88v8Qcm9uluTj/Fc0YLp0cU
 g20FV6/71dDtDCQCgkxx2hcFqMXgRsgyKfw3c/cizlS9gc56KwvAyMh3rvSrMeyvz4tyXjoKh8
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id
 af79cd13be357-94f12f83ee3mr578813685a.79.1797563134258; 
 Thu, 17 Dec 2026 19:05:34 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:3066:5551 with SMTP id
 af79cd13be357-94f12f83ee3mr578809385a.79.1797563133701; 
 Thu, 17 Dec 2026 19:05:33 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bc43bd1281sm4910761fa.31.2026.12.17.19.05.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 19:05:31 -0800 (PST)
Date: Fri, 18 Dec 2026 05:05:28 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <aySi-B5VE4TuSU1M@umbar.lan>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24a2ff cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VlkEdRcKNTlNkFRgawkA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX+XULQjIHp3MQ
 tIgFAcsxsvXlzSKoe3KSvXj8L1HQ+NiuC1AXP0KCrOIeHQIZHR8aE9yiVC2N2r3OEyKTpA6K2Pf
 qp386OfqZzThHQnxN0nGZJ/QIwrZbSGpsKYovm9UJqHKSxWUsewOVi1E6AfGqiNxdyP5E90IeoS
 0xorsGOGjXysSNzq95ZVgvTCV/DS0pHkRp1AE+jtS42Y9z9p3tDGjmYybRMC/oeqdAeVvMz2+hU
 wQBLjjfPgxwoOMo+h6Am5MpTJRZuvjwoq/KaHqk1glORHE74yusKYiFRSD/NitUz1DrD171pnn6
 MCdDbcwfcLWJNeg96LzcW4eNuHH0WrhAxop+lN4Uuyf9UbTrc75l+Debh/DQE/6884h2niEXNtd
 LYMQ1PK+aI8Psdj9bR7SxQbYa8y9jOQH72WdE4BSAYp61zfoftPCcnGuinVawO+5mjGSHvl2vI8
 UHbkvFsvPpkKTZTILHw==
X-Proofpoint-ORIG-GUID: a69HhQKcbhUbHa0ee0usoT-3BQij5aqw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX04BUcAjT9oso
 +o1MmkqRDtd//kKQiy3IexHnZaTJdFH8Kgqp8YwKRo2aQLbLJlHpYODOjsg5jK36SguqD03e24V
 r8TU6+ipkz6r8nSvWEvi9czGjhIwHqQ=
X-Proofpoint-GUID: a69HhQKcbhUbHa0ee0usoT-3BQij5aqw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011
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

On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > The short-circuit handler is meant to restart the module up to ten
> > > times within a second and keep the outputs off after that. However the
> > > window start is moved to the time of every fault, so the handler only
> > > looks at the gap since the previous fault: occasional faults coming
> > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > and eventually turn the outputs off for good. On top of that the limit
> > > is checked with a '>' before the counter is incremented, allowing
> > > eleven restarts.
> > > 
> > > Start the window at the first fault only and stop at ten restarts.
> > 
> > This looks like a random fix that's mixed in with this series for some
> > reason, is there a dependency I'm missing?
> 
> Sorry for the confusion. The LCDB is used by this panel and it was a
> part of the series. You merged the version from v2, but later I checked
> the Sashiko comment and implemented the fix. I have been testing it with
> this panel, so for me it was easier to post it as a part of the series.
> If you prefer, I can send it separately.

And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
need to send another iteration.

-- 
With best wishes
Dmitry
