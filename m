Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD93606A699
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EeySppL9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86C9F10E119;
	Fri, 18 Dec 2026 03:04:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 411A510E119
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:03:55 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHNu6NK3033274
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=nY83SnPD2qv2q1XO5McOE940
 6lYOsh2yIzBOk4lDjyM=; b=EpJlNciAfs7/5SzdJO0GCJnwxM2+vVWzQF7NH6bE
 qMpBn3W840Y3lPp7/vLsyF1fhwWN0d5waq+crw46ui8RFM5+mc3X2/Eum7NRJV8w
 QI4cqavJ10T1XpWfmMtm+iYxe3YXPzv/c+2mJFvtr/c1fSwhcJ8BMNLl1y98ip1W
 Yzmg9+tnyULnCDhaAZO0mWpV7+homD3o7oGuvy+0ClTFo3ptCSevQLmdnR6K7dZW
 UScof6tgy86jlxjSquSpp5avN4NESbysQmGj9MoxZrIO/S7zjY0BQUXi+lTXfAfa
 K2ccMsUG0XBuq3rWnjnMSaSH1S+IR2ZPy3fGlYslp+6t7A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvem36v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 03:03:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2005ce21so280573985a.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 19:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797563034; x=1798167834;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
 b=EeySppL91flx7tdQ8qS0DzYbLwtaOgnAH0n0fZ7Ba9aIycIf0Av76yFGxjn53hO7Us
 Sls4Nc4jrK5AOsJDg/91oOuN8brl+b7WL1aIN4ICwidkjjQdrhiKKMSnlMPCkpl5vj6L
 e4UmTle/CbhsHVJK6HNyQMUdZwgsSBfVMR0m1FrjxaF4PH6olNsk6462UoqPdWiws/sf
 JOc6MoXBfGPjXSCQm2nABSl3gJWGgASfYH5xcv/G0RcYrX6edFKYzQ0SBP/082cYYLqQ
 i3wyXJr3IeKsUGPB0ijLEv0TrrIAN6kCJMOenRWq/fBJa9Np7Ef/Lz8RVQzKyr9ekE5P
 bJYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797563034; x=1798167834;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
 b=b5vwTdQuZotnEZiEpSP98QMSG13B1dbEbeFWSM4FqoaVy0cOmxGzVmh7EEWasHmAWa
 eiQRvqyFnnbVnn4gDwHSBy6pwGkUrQILbyQgYJfebK3rhlIehLccxr5c5PDOCsZySraQ
 PMbgtqDqkWTSdRFfyYTdJXw9ZQjBi7uA5qCybSu83Geb3wKssqxbtKudlBFzks5PN7x0
 yCJUgrm6bgSxXaY9FL7RVBv++otIuGjCNl2cmIRbYhaKCro+mMNPBdkkSG52c2vDnjyy
 l27eGPr39uOSC//70YMu4h/m9WA4xEMZOZF1t+WxX2SqhXUcDwovzxqCA7kosbKUaP+O
 DoSA==
X-Forwarded-Encrypted: i=1;
 AL+hErG1pVK+2ooNbacUtOUaO3RiOCvkzaDuogy3+zniBq2r8JzMdbBq+9qhJLwOJM+XQrhCTUE1rTk5JoU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE7U5VYLZNrlgr1EmagROn0rF6DMFPPQpk9gfpIvRR8tB1LgXF7
 zU/pHaMN1aYxFqoC9bk6BAVDHHN5X2/CrPNF4OUfAGHGVS2U3hf9fLM6CeVPUq5y6opUg0c4stC
 nqt+xsBs49SN8Kg9Iqp6cMSBhct8FmqkGZt5k0p9o++0v1138CrwxgQLKzAGCYPY52L+fBKY=
X-Gm-Gg: AZFdTZc7AHndJjyT8Q6rQiB7JhPX4Bm8vqzyiWbOJD3MK6EbVR5vJlvSsK6FLuoexUf
 /FgPo/bU+chwbUcwZBdDphU2HRzuKX6cuIGgaIVTD5fezxuWSbx5nnPN+9wdcPOZMrojEoA1Qzb
 MRFb6JobmcJQBu48v+UPLgrV1EER4a41KnLaNf3QAMNU/7CYYRYvZY0UoknRK0eiH+z3lAgscLi
 rFcAYtdcp7kAyzxXvrI3MLwdiD4ZXvI1txdJ/tTtHStPCGL0FJhFa9urfcV+HdArkrMPmWWOZDE
 q4alEThq1lYsp5kYFW/4BSdkFXpX6n/jfzMr6crEOsCIVXnZWbQO59HyHH3Ey5gy3ofiSPvF6L3
 SJhE8gxXNCt+GUpLuVpV4XH1RJCvmgqwBbgJJwDL4qnIMshy1GaN/qHLBl7kQUAC1CkcKOT2M3o
 NNpm6YlII9zcvs1RcuBYE6+UsJ5/0rftuImztZKKwC1AXb2ADgNfREMNfnPp0GCjo0Qyw/5tv3
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id
 af79cd13be357-9504dec2688mr201771585a.59.1797563033618; 
 Thu, 17 Dec 2026 19:03:53 -0800 (PST)
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id
 af79cd13be357-9504dec2688mr201765885a.59.1797563033133; 
 Thu, 17 Dec 2026 19:03:53 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9dbaaa579sm16232581fa.4.2026.12.17.19.03.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 19:03:50 -0800 (PST)
Date: Fri, 18 Dec 2026 05:03:47 +0200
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
Message-ID: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX+TGf0drAunlc
 wkPWbiak0R827CjHUFial3X4Ac2iOvNOKA+S+R/SIKBeic5q/fEOAmWf0MLDm2dzJhIr/ItOC4d
 rQX1yfPpCuG0VXcsDbhToeK62Htu26U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX9mAw1hlq4z8F
 n8QC0cx0IecahwaNwDXRwx/qkIDkH80a3TUUZv7vAAfrEkph6wmzbtGrYg8LbD9dBvDPJIuyzrm
 PLpxCMB2LtYyjs+Z7dm6Ht95yMY7EEGKeRjg4HT2mj9pjFY1aMVIFxpFHjUiQAhHmgayOBJN0Zs
 agpMOH8g5oaIDC5w4zbdylYqSsEWTFj8rsQ2pudgR9dAmaHkGeDShNO7VH0ysmbMNPpys8nZYRQ
 jp2kpfDRO2zGBGDuMZXvb62J+Ac68MmseNVSEAvPXcrMvdBwC/E+zi/ahVpMDLD06eHys2CYwlP
 NfKXhlb6KL4P9aIh8qpTA97PeD9alKXNAjQHfGVnI83qvYfqaK9Hui5zLtqix8HDkYbr9jy9aU0
 7cqvdmZSqHMHTRn624zpG8F6Lx7qEYDjCZn6maFPsGHdtsc6GN0sVD3zk73KQCpYh6JTEcqcKY/
 2GpHdcSUpmnNtzRIEig==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24a29a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=_Ve3lMYfJlmxjfdNtfMA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: v__-SCOdwk7UZcKgzAoW0v_KTWuAj8i9
X-Proofpoint-ORIG-GUID: v__-SCOdwk7UZcKgzAoW0v_KTWuAj8i9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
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

On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > The short-circuit handler is meant to restart the module up to ten
> > times within a second and keep the outputs off after that. However the
> > window start is moved to the time of every fault, so the handler only
> > looks at the gap since the previous fault: occasional faults coming
> > less than a second apart, e.g. one every 0.8s, never reset the counter
> > and eventually turn the outputs off for good. On top of that the limit
> > is checked with a '>' before the counter is incremented, allowing
> > eleven restarts.
> > 
> > Start the window at the first fault only and stop at ten restarts.
> 
> This looks like a random fix that's mixed in with this series for some
> reason, is there a dependency I'm missing?

Sorry for the confusion. The LCDB is used by this panel and it was a
part of the series. You merged the version from v2, but later I checked
the Sashiko comment and implemented the fix. I have been testing it with
this panel, so for me it was easier to post it as a part of the series.
If you prefer, I can send it separately.

-- 
With best wishes
Dmitry
