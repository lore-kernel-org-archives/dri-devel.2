Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA740606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 21:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ij2/x2MN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FO32uapK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1083110E1B5;
	Sat, 19 Dec 2026 21:28:46 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A492A10E1B5
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:28:34 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJJbsbC3730303
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:28:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=; b=Ij2/x2MNdWPX67PF
 MLsZYLlNAgnbRjJDfeJ9Yu+uXEjHC8+Vnn/AAt3sJgKJ05SJ9fJBMzJbPWAatjYl
 Nwmvo377le48/d/LEHm8CdOxFWDwJKI5CX44Q7fXZXsOy96iqbwPFceNBqm28Orx
 pyqr2pqVx41rwh9PUBd9RQDSct6Yn0MrhH+wfFe+j/dDuGSFPSmz9agkGnMh5Coy
 1XkD7HzINqRn78JmOXbirID3io3IpbYx3sCELB+muAnnvHFlHz5Hp2BLc6EdKntC
 TNf5ObnsSdmai5RoqEbOgxVCQuhI5Bvjcar4iPKHujXUCHQaoy5E3/Nma8xKucJW
 Lq5EWA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nt7mb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 21:28:33 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b8eb69a206so6111707b3.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797715713; x=1798320513;
 darn=lists.freedesktop.org; 
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
 b=FO32uapKbKBwNZtZWKZNWONkOokB3+mg6H8KTd7We0m0FCBCh2OYVsPC4SSLRhqjwZ
 pirp1JtlVr6uqEwkea+MEuF8kzcjO8mlbaxaZLIEjgREZv3p1EX5Ofs/6E2VUMlC1WOm
 ZVwn+FU9VrzFhPuQnGL04tKVFUAvZgS3xYlmGemeS3mhkdFbGtw9udDEw9ZBXgcLshvt
 oq3wkwXv+0s1NTGx6vDq02kgqd+cAt9Z2Mu8HOjFRgnZ3R2/KFxXs4cvukW95uDuS2Ur
 li60rZwAzxlIspv78wFrXuZZoObOLn3lXsfTi52gNn2RpD/RpN7pbsh39IdP9glKBWZ4
 i3TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797715713; x=1798320513;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
 b=Wff1swvhZZ6YYbt0ngqenQwimGYed7TMxQ6rgSByhMAjaeWLc4R8UkfJc63UVSzcCA
 kRz3KPkwubnSII3/+bPnHZMfAwaien18F+3B14GNc1ImLXzB0Rf2uyzepqT3KngtKDCN
 dtPl4AE0AD5b3bO4ssEqP7YeeYgoWLhPAzuM7GKrhEQ787dIj1GNK6KxhiYJvKp3+0pr
 4cCYhBfW2lmUv3BYD7eVtXALBDXPqXh8yfyl2nIKKm7V7gP7K6A4zMttjS84WUZHe5B4
 D77jfBQoJfr0y6Pcn8NmUrXP+4jUxZOMj+HqdIXl0+ZrdrDVtZGW1rDh8ji4vIVr5hhf
 r7QA==
X-Forwarded-Encrypted: i=1;
 AL+hErFXHgXDHtjVT5Ux/Y2FcDyb+5F1YDz3dxqn0vMZTfHAB0RmNdFJSywlbRizAAisPVGJsdPByCTqVgk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHlVkPOQDENOnkW2+f5z7+J41PSO9KbtAv6eyH7UYU4DsCAO8mw
 yp95nKeiXMiBp693aIQoNsJ8JGXColt2hC1+VlsMLsiB4o8v09fsnf9fuk1x+xmXtZKLu4hLzLh
 7ymhCYEmYeOiLb45+L1AiwbGNjqeFo1hn4/vJ1CLztDPOJ+5++AjmwpqneIQ03dC7bvBA8Oo=
X-Gm-Gg: AZFdTZcf0gxI78izry61a70vs9G8D5PViBou8LWsO+TUFaaN4GhaZACxpNlczWlIgkT
 rT0IsMQqTtuzunWstqLRz5Lc21y+roD/AkvK23KVv6VxtfZKWaHVMdA/p44ObcNJP642wViIPAb
 Pji9lkC71wOAQHgUCWWm7spv9tEJsPq44HY2RNLRAE5G+E6gyyT4xAJuArddU7MSA7L4fPXIz9b
 wF55+mffZAijfZVlpPOAJPTHQAEehF7wrDZiM6ut057zao3K/bR4i6dkOqc8WrN4cp2QaGt3/Ro
 PSxV1zWmqBRfPrj9JKdlwlBXii8Td16awSvS/nW0ro/HmuZCjzW416uvOqpbc5B0AEpB+0Zxedk
 Q+qO+4gcqsza9ezcYf6y9xMwXidfcMA05njnxF+rKgiU1vSeSXu/6dKrWX0P8/o9/nswY8mxPlQ
 iDdlHwhzAz5iEXDbYoQy13oIa83n543nl+LwRSKVTGG9Cc1ai5RBmMsDA=
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id
 00721157ae682-8b8e342d33emr8836987b3.68.1797715712949; 
 Sat, 19 Dec 2026 13:28:32 -0800 (PST)
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id
 00721157ae682-8b8e342d33emr8836897b3.68.1797715712325; 
 Sat, 19 Dec 2026 13:28:32 -0800 (PST)
Received: from x2e.localdomain
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8e2d3d4c6sm12940627b3.1.2026.12.19.13.28.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:28:31 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across
 channel removal
Date: Sat, 19 Dec 2026 16:28:30 -0500
Message-ID: <179771571044.86765.13883014140548494683@oss.qualcomm.com>
In-Reply-To: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b26f701 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=u6Py0tYC9dqGaUU-lAQA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: FNCvwy_J0Ez_a8lkK6y4pakBxWqlKL6d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfXx2jiOh3+Kn/L
 OPiHr3HPaMhk+wBSlg+b1wMVZxMylAGtxf89R9Lqk7EEUTkuerkUkvkOZgqDwZ/Smth3obUmREv
 UQ3lsCPIvyDNst3/5lqk+Lo5H/NLCXoD3TOm0C3mFz3zdkQ9IzTqL/Tu02skXRaxTHrCfegYlEH
 +GFmWaczGhy+CDYkU94TxFOY9xYzjClti/9QIM/U+z1JWN8WR9vz6tM7pjOaunV/00q3619jOkv
 hkJiJMPCK9gDektrvvPwFpdXLj8SgRZ0aQalXvCTEQIx1Wyy5nrsMOBtf1woJBSYGjTBWW1dson
 e3rcqzqTMqlniLn7EnEHY//MABjXKPBou6ycuRJ2UzG9npvraNfdSZ3KXooUjIFCX1FLXFkKXiz
 t1J1JuzuKqle4VGlVKGeA5wJu0ky4zUaltXG0p0Huk1NqooJXuR4Z6tN3TRV9ACd/rI9RTMPWSF
 g84gziW9A/3/MzSKsAw==
X-Proofpoint-ORIG-GUID: FNCvwy_J0Ez_a8lkK6y4pakBxWqlKL6d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfX5nzBLNfsHHFQ
 /g9bhV/dA/TzBHN+PBnXH+feEhVk0D/E6BZnyVyBD1cmwfmPpmocwfcWM9IjkB75PJGSzzj0rjz
 bM1FX0MGGSn7i3yKQU+LbuOwPTrr4fA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190085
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

Tested on Hawi MTP, backported to a v7.4-rc4 based kernel, by crashing
the CDSP during an HTP inference. Without this patch the kernel hits a
BUG in iommu_pgsize when the client frees its fastrpc buffer after the
crash, and the client hangs; with it applied there is no BUG and the
client gets an error back.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP
