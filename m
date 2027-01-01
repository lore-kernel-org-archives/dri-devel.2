Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADA5606A684
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 12:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROb6nvQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/+yajgx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 750D610E59F;
	Fri,  1 Jan 2027 12:50:48 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCE2810E59F
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 12:50:36 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 701Bpdrc952436
 for <dri-devel@lists.freedesktop.org>; Fri, 1 Jan 2027 12:50:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:references:subject:to; s=qcppdkim1; bh=yGfXoRWUSU5Vl
 JW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=; b=ROb6nvQJt6p8PH5rOh/WmT2mk6Fhl
 KDWQSfG+sdfALhbCeSRuKpDhYO4Szg4GHihZ5YWN4BZXCm3bjPHIEo3VTl0wRlCE
 g4LYsMuL8b5UV7u9sD06buE1cZw0+OtwcjKig2bKsrV6qOtzDz9gpzKyElHp77fq
 RTpsZm5qzBq0EgkEiuvFcAq5O3R8ptn4jkgkuYVfaKSuThUWt19iMXpAJYNP8TAM
 TqM3oYTro72p4gvnqSIViN0qhTWw0nluyRjgXnVlsw0ro38PBqw5ITKiF3tclpid
 I2+fRnF/YvYW+QSgBvsFNfec3vwVvl2sLeCf9X3gzIu2fsinEerjAVlPw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jx6sughps-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 12:50:35 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b922e41f4fso101069537b3.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 04:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798807835; x=1799412635;
 darn=lists.freedesktop.org; 
 h=message-id:date:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
 b=Q/+yajgxnnVCdqmTCJ80ORL4uLaBBgKZebpsyw4tZv3MkNB5MuzE630a4zXB4qRaV0
 EJWtwslZQJ8M7rQhcSZK5gllIInmb2TTs8i9FF2hDdMvDLVsdCnPbxK+BQJTyFt9XlrZ
 Iz2RCC0BHIuRhh/wSqZ5Qjo/mmSlcrzrNC1S/8om9BwvVnIbpnkKyWuDkchxpLrXTfao
 5PuHe28hqYjsGOcd9bk7yxbZn5wP/rcTpnv8loev+vh9Ji/htthdidMUxtdyUs3QKDFr
 F2sVroy5FSgBF7gdp6IWPW2ZqF8n0UvhgbFPz08Nha18uc4Jm4E7fBcLt+ND/K7o6b6+
 8USQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798807835; x=1799412635;
 h=message-id:date:content-transfer-encoding:content-type:references
 :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yGfXoRWUSU5VlJW6TWd6TY/HBv8uBuRyICOKFZ7HuwU=;
 b=OOGdf0Q9PHbMBgc05ue0GN+f3X7p1f33h2FGCdClUIQrIABalCOylwdtBJ1MD+4V6N
 wFAe9ruAxsKk7HI45I1aqZSgiBQtCRn2x0hpNvKnYrrfuk7o0mtPMTPGdmadLFVnbENm
 e9e5bti0SRpLJgjTwbpvS5sEaazuLFoQP1VKQrfSbGO9JqrXPt/7YUHC+DhEs31cCvEk
 Sok+Lqv36QRHJgX/6v2cKRm/KsrCMtr523IqQP6g1jJrItRjQxnf/k6D8b1gKIWWb7pk
 UqM/Bpjb91x+yTJBy9UZH3ivLkC5a3PJqAO0UUA8stg7tuPgmf6IRmE2IUz0IC8BEAE+
 bvhw==
X-Forwarded-Encrypted: i=1;
 AL+hErHOqLPaBlJcKSoKk/qrAexGrOk03SqV9UuphRqkub0q6EH+o+dkahUVn27RAY60mU3gUpAPCKQNHAc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGzhrskFKIghA3GRoGjiEYFO9DgfnTmc7lIyE16rkKxlAg9QYnN
 a1sV/8GY1moJPEZ96YukwlJ/oG1pgcErG7T55pIBIzmR4a3vQi0ENwHfa+omzLXK/m8H4L7abTA
 zRf8+OqjvYSpkigGjeDdGfLsp2O7obPP3zeXnbu+JZeq2HcdAeJREOBZhgn0o63O/fwGWGj4=
X-Gm-Gg: AZFdTZdIKjva8y1w/ZgtR3EurWRpzmszGmWcNCfJDRB9ydDUuFNFG+iae0szQ3Emy9+
 SJro2Tlb/7OVp9q5cKcFJU8A1nut7qOKo+rVwQQAbRInYCBa6YtJ6x2qEYX37RdjHK7jAb7CRLi
 oU3VFe/TiT/ceyk0ileJH4fNK99SJN4OA1EOnM6l34etDJ9q6CMng3SxSoPVrJQ1HnUaGR2sDqo
 pp0+lPt/2yOoGtfps+7wMJniAHahdLX6zNldXFAiRIut5AEh6QXRsq6ix0eTpLuXnSmqxcbAarr
 xy/8ytOPStYKSZh9c+kQnUMpX35aC84F0yucNKG783pqIhyGsPeS6UYmm3NI3dNBSrAxX8lEQaf
 g0f+BtFf40fZ3d1Nb9GznjqiKh8X4TFagfVvoNMmyzJF82TIpEr2zh/qNSYPuGiLv9/tj+yjbxD
 d0vLi8l6Pldq1c7wsVJrqunnpv1wS2sgobdxUNHIRml9hXuirLoCipLW1BRw==
X-Received: by 2002:a05:690c:7108:b0:8b9:49c6:d2f0 with SMTP id
 00721157ae682-8b949c6e9e2mr61484877b3.64.1798807834823; 
 Fri, 01 Jan 2027 04:50:34 -0800 (PST)
X-Received: by 2002:a05:690c:7108:b0:8b9:49c6:d2f0 with SMTP id
 00721157ae682-8b949c6e9e2mr61484837b3.64.1798807834265; 
 Fri, 01 Jan 2027 04:50:34 -0800 (PST)
Received: from [100.117.202.52]
 (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d9418392sm17302859d50.3.2027.01.01.04.50.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 04:50:33 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>, srini@kernel.org
Cc: ekansh.gupta@oss.qualcomm.com, arnd@arndb.de, gregkh@linuxfoundation.org, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel
 is removed
In-Reply-To: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Fri, 01 Jan 2027 07:50:27 -0500
Message-ID: <179880782715.805945.1762672129112989336@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA1MCBTYWx0ZWRfXzvXoMD4X/rgZ
 r9fyooq85p36Vs7FH0Lv8YQnHA9xHaevJOJs79pMJY0Hh7gHlliiQV5hRJ/FAn+NuzRUI0UAlBH
 AQkCRKLkTmGykAY53NPffjIkIEiga9vJ+bp3BRc9vDXv6BeERuknN+JVpew/0AbrerJr5MY05++
 2/2+d+07Lgadhyj9YvK7LDfgGHUNQbsIjUmJHKmaV8Uv5ULPwqXRVBlOT2GoWviiXsH80x7ICGe
 s/Q9QAKIfc/oXp45RNiLWJwR0WRjPxjcwAaXnbd+yCD31SE79CYSFg040t/Rw1ElTxjeharZWRD
 IaH88EqiPZMdRzrq4EmTsILgqZUIJCLvaUtgGd6crq3nZXfR22Ip6d6rZjCMkhOjsqdveapRx/E
 us39Mho95qnSyyjzCtdqmsstwmkvpf5gz71aCcBRmN8VhVsSJm2fGhj16XH4yAlq7g9HIHNXk3/
 OmDEH/chDAq+SXPZTLg==
X-Authority-Analysis: v=2.4 cv=Aq17T+9P c=1 sm=1 tr=0 ts=6b37a11b cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=SneaQWK73k8xkoA2:21 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10
 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=JS8U3uj1XcDpNDs9vDYA:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: LQa03hRXje25A0LNNHGoJB6JfHlzZGAw
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA1MCBTYWx0ZWRfXx40x2Ba0/Cla
 Pc2a7oYrIrrVxm+5GmDY/SBQyhYqa8KxekQOx2X5+Mg22305RlCXR5m8UTka/N4rqJIxfHBBSqs
 FhMo3rKfDvm5ivC2l6GjfSjCpBgNoDE=
X-Proofpoint-ORIG-GUID: LQa03hRXje25A0LNNHGoJB6JfHlzZGAw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 suspectscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010050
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Thu, Dec 24, 2026 at 10:06:47PM +0000, Ramon Jesus Miranda wrote:
> A fastrpc_user outlives the channel while its file is open. Its maps and
> buffers are then released through session devices that
> fastrpc_rpmsg_remove() has already removed and that have lost their
> IOMMU
> [...]

I tried this on a Maili MTP. Crashing the CDSP while fastrpc still holds
buffers used to oops in fastrpc_buf_free every time, and with your patch
the kernel survives it.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
