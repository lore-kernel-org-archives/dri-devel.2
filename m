Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0267606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZlzRiGt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfMv9cXs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0053E10ECD8;
	Fri, 18 Dec 2026 03:13:16 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C687810E174
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:13:05 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHNtuJU1821407
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=0dRs0di3tCfETKBIb2J6cFUo
 aWB3QRhcYHtdL7z+sGs=; b=hZlzRiGtKb0RermkZu50v6kmXXFCkkEA1ZCzxyAl
 phEKXXkCAerBrZxI49bxi6DbZh+yg568O9f3AgmifA7IJgA7SUI4mX+hVYKR8m3A
 BNrfEea1eOWxsMbfwRXrhipxjoZieaf2DFZGhfIUHpa+Vxa7LMjk1AsGbmV5IF4a
 L5S3Cj84h7xT/SBOPackDcWYA2esqpj8rYwH6OPYLlG+zt3sSNB0CLWnVJ3YtwHu
 FuRfhMgUUqXvZvDSmaczlGUljAZ9wfd7WJflGsV3A2b1nqexLVBVFQAjg7uIsD3A
 jkb242unP+GU2i27NmjB3xPZRxEPadM/RLE/cmGrTJNk1Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s3sf2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:13:04 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923e2003705so6671006d6.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797563584; x=1798168384;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
 b=YfMv9cXsYpzyWyETZAB7IdzMB9qE4YihlgIGNRJ1DtyeSVoVmMMpUt5ijbhgDNOMhN
 HMEhCPxS+kpUBgSWswC3NXkLVfeRUjcLQ4G9G6lFeZMem7H26+dg9sBOFawOSWhNQMYB
 gNuCExFRYSaBoOkxDoeeau5pLBVYVIKfy+2cTOnKjCtYeVzELYtmrA3tZOTU8NHs22gY
 tPDvyopsyq4TRbn2RbCI3e38Z29hWsjCbewEeiD2GiU/PAvYMfcUqw0mV7p0O0f2NCrK
 +dU7wVf6KqDLxlnw3gMhGNZTpXsS/F0EZat9ndc30ymMwmTT43Pp25m8jgQ+vJQRtslf
 FoeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797563584; x=1798168384;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0dRs0di3tCfETKBIb2J6cFUoaWB3QRhcYHtdL7z+sGs=;
 b=GFHfZXWYEnxyNRId4Pu6kxeNtl/Q0PZB7WS9nJ5TTWVWuvUtQl7ZdlYR2LdSEBKVwG
 H9FxSJKPvTBsNWcUF4pl8+dD28ZgJetoIjoJ9TlwJ+HQqbWCmh3uUKAlUmIhaX0ZU74z
 LPQhP+EMeYW/n/if8JbJS3EtpqG6AjB1ixMTuCcvkO1X60bWukIODsB3vF/pi54GjIcu
 QTsXkKZEgPqdf5WM3L1Alg2a8GFXcZcEFOdon03gOgLCG/jwgOVpLfMwOHemcoP0GExO
 eMRxjQvhyM+xITkuUJL0+6VY4sqt9adPQWwfw0i9KXgQoXs442+aktd8SnfhgwkuDz9C
 WZlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEF1vu9Evp60Sza5T423nV1uJDBYZD0UnwlnSjeEXwDALZO5JoEz2mAceRScS+EDryPB7rIApQ9Lho=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBW+gBy3MjFaN49IFGukF36JlqnR8MbhPH70KjCaG5mYnCS6Lz
 xR0wa9K76lyp4QbWvebm/oGCeGMxe3uNEJwgjc4SnNQB1LpmEG9U8QiISe9sfol2MtD+xllF9ul
 u89xNMPis6bgrzCcNd65OBhC/fuQtWr/wO/rrNjfOO7zsY3rvTicGDIg0WpTkmP2odwrxJhmkXh
 25qP0=
X-Gm-Gg: AZFdTZf+d/Xw9f+nLhOFiree7qenXgq2CYEHIGIH+GtCZ0u1M8RF8SR3k3EEWxaLXxb
 1zY6Pz4DLBlIVxSxmHqw8wI8EhrAKufhe3aPPy16uwdY2hNrOuQ9RqkirTGMHjujP1Y7EFtXzeH
 WJZEuWthCpYt5W8DeLG3ysPvH0kVtApP5lXG7FofK8pq1BqIP9PzQwBVWAdTlpEm470xM/2kwem
 RhryGPuk7EauVchSrJdUgHoQS/CDKJw1zpQn1X5QHHgw3zdyrGtr8K6PRY2DzLyKaZtVfmQum/d
 vzK8nSCEjrLYvrgt9K9A1Zce9WMAKujrWLhm5S5dwaQdFJeuFzr4vhe7FnFKrhe9ox1BjKlB1FO
 rxb1EfA66eakOZ2xw5cv8mBVmTNK1vviO6FtCl5Sm8olUHAF7OoExUU27pNN2sv4XgdDjf4fz10
 QWJdHwqXjJEbMcQEsaVjB25pAQC0gRP6HxXV72/dbBnUbbrl5PAMYVAR9jDUEMLjxd3dyU2k2m
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id
 6a1803df08f44-924535db3bdmr74106656d6.26.1797563584037; 
 Thu, 17 Dec 2026 19:13:04 -0800 (PST)
X-Received: by 2002:a05:6214:76a:b0:923:d391:e113 with SMTP id
 6a1803df08f44-924535db3bdmr74106276d6.26.1797563583495; 
 Thu, 17 Dec 2026 19:13:03 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54d8b541dsm1418643e87.71.2026.12.17.19.13.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 19:13:01 -0800 (PST)
Date: Fri, 18 Dec 2026 05:12:59 +0200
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
Message-ID: <w6aipi2y6uyyzkzv6dpzcqxkzypzren6kjn6vnsrfwiniah6pj@zmleuauhcgjx>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
 <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
 <aySi-B5VE4TuSU1M@umbar.lan>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aySi-B5VE4TuSU1M@umbar.lan>
X-Proofpoint-ORIG-GUID: qyJ1IqfgAyrYSh2JCyik27T3Wjt4MeD6
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24a4c0 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=WaJMy8BZJBJIDuFmuO0A:9
 a=CjuIK1q_8ugA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: qyJ1IqfgAyrYSh2JCyik27T3Wjt4MeD6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfX30V09QpJsVxa
 4/zE54Uo8qtTvvEdqJWerut1GOHWqkZjtN/pu1Kv8x4xB3z1gkiBRbgl82p1usfTuzR3NpHJ3Ux
 pPycfGFzdMcTKWbH/hPk3hEcNFn0PReuBI0/tP1rdLUNFuLAopoeED4+Ubev3orv0IGEyAQOB7S
 mgL2sP1Q7x57tHSQzHq2AYxq0NiL5aiRmynr03Ypockprod755SW5F21/Gz4Tu6bulwavLb8xGA
 d91pRBF+6uMum3egukN0NucPlhx+gICdmQXk0ensQ0/5J0QK1BASjSYTGBjQe9g+DWt6Nau5YPv
 l6K8cMM63IbQuM5it6JztLzIJlfIJjte+bMJK95jWxU5ZqbOHWeZaAF/m84ey6/g1BTLv5AnMfH
 FJ3Btu5pXk4ZeOaD4sF/6vgOVzMqYrSDlrkhGsYTccP6mSt9CY0p1HvSs+ixUlBNd72ugDAxBcx
 lKyDCymMBPPGI+SerYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMiBTYWx0ZWRfXwbk3VYyUuXni
 6eEETo3Il5J++8AmwQYt3q2twxQ2jAvKW9M/oAl1yrPII1BrY3s7md5NMtxFFYFyR0kXQ5/Uc45
 WVGnsaTCT8jYSvHITph79yRzDOKlhm4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180012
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

On Fri, Dec 18, 2026 at 05:05:33AM +0200, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 05:03:53AM +0200, Dmitry Baryshkov wrote:
> > On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> > > On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > > > The short-circuit handler is meant to restart the module up to ten
> > > > times within a second and keep the outputs off after that. However the
> > > > window start is moved to the time of every fault, so the handler only
> > > > looks at the gap since the previous fault: occasional faults coming
> > > > less than a second apart, e.g. one every 0.8s, never reset the counter
> > > > and eventually turn the outputs off for good. On top of that the limit
> > > > is checked with a '>' before the counter is incremented, allowing
> > > > eleven restarts.
> > > > 
> > > > Start the window at the first fault only and stop at ten restarts.
> > > 
> > > This looks like a random fix that's mixed in with this series for some
> > > reason, is there a dependency I'm missing?
> > 
> > Sorry for the confusion. The LCDB is used by this panel and it was a
> > part of the series. You merged the version from v2, but later I checked
> > the Sashiko comment and implemented the fix. I have been testing it with
> > this panel, so for me it was easier to post it as a part of the series.
> > If you prefer, I can send it separately.
> 
> And FWIW note that Sashiko has flagged an issue in the fixup, so I'd
> need to send another iteration.

... Or not

-- 
With best wishes
Dmitry
