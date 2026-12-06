Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFC5606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 11:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia94itdB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MPO7+cLH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D976010E2A4;
	Sun,  6 Dec 2026 11:14:53 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EF4310E2A4
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 11:14:42 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AL0wR346490
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 11:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=XcK61PRmVs7cp0k2nqDaL8A8
 gKDnFL8/wyKAOutJYEY=; b=Ia94itdBYJYn4N4imcpufM7fzR41YFfZULRBRcNT
 tFjzXYfiAxcnf2jDyzxLPWVzCVDMLik62aet9Iknma6VI2LvNJeDL/k0PWiEUaF8
 vOpozJqvQHDkl6m9WOqOAjc9M3Bs4iz56BaA1yq4h+AQF8zWSJkM1v0SHjVfdp0/
 zYksbJLab1xc6kTMYodN19WpT8AZmtmz83PthnDuP/LMtpJIvrFejv6AZiodmazD
 ZXVDd1bDliiNdFjog/rWQas6QhE0V+v/4vGVhfml+IRO113quXcDw4NbOKhwRO+E
 jmheHRr7xTuQKoTXrX7MBH2sRmz99IYgM14PD+nfasxV5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc3dch-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 11:14:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-947a607ec40so242686585a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 03:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796555680; x=1797160480;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
 b=MPO7+cLHFxejQbxsesTw4Xy9NDPknd8P10XT+5EPiozjTxoXV+g7VocFTL0TB9P2Z6
 pIL6MMZMisJDpW4rvwljK6I6Vu09QxMcYuj8dI7d7FoHxe8/fiEyPuubbrM6XUovFDTK
 pRc1kb3Ck8UDg0xBpZJ5bLugNacmGSr0yPJjcLr8d8eX2ZTf3h5TcyQwRm2odfS0xdKZ
 OgHOXxXelvMqKkIpD8rCP6MIRx0X09UbAsna92QxX20FtuvcLT9LQqmKeV0QrEG3GTt2
 36yMGX3udSFiWnzGkFJoh94j57ZXEQMed/ujcS+BLtMF9oD+sHFjaQj0Bmeu08WtTNyC
 tsLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796555680; x=1797160480;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
 b=daNcrZfWEVwAPoz3GHKkVyW8G1RdhPIAZCeEsCw4LvO7Cm/vc5U/XYlEipCVO/IsTM
 ZMbzvHlLBlJZibroHPByoKw9/0+nlwRVmBkvRIzRbokozdesGQipfioFlE74e8Sv+v7Z
 kGreEFXeV1yVMSkfJBkBFMCuvqshNfOSJVpO80BxBlkjkOXTfo0FmNJuvwBR5PTq8MDd
 epVHT1U0sdoYjVdsB79tKE72ALSQHXTH44P+UDbdIiLa82Putqhtxy9ABY+Fp5az0jzs
 h3ORBDbp3i1ijoAnrFV4T6aHPcW0Z+FjyuEPkVQO3Q63+Etbo4X/Lda3D8lgfYAjrlJn
 K+FA==
X-Forwarded-Encrypted: i=1;
 AL+hErHlzGaeqYkfhG7PttxYOfVONVI1sqLEa8K9fxDuxuFrmtbL1PqOfZa8vi8Kr/pMACAxjNsAdqdQZGg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/FdVybjy4RSgFsFcVtLImofxzX7Ytr4W8n6JbR8kuD0f4Oy+Ld
 ayEXJib4VtIOvt2ARUR/dgw/puseuVk3Lzm5jwkxlTaogrlqYmlxtRYMC+afROTWbSktTP+lt9M
 tS5c+IJRLT6C8/XzJa4PYI+Kp+NNnTaWgKAgdTJKZVaoIiamaQVqYIU6yUqFPqfeKk/duhHg=
X-Gm-Gg: AZFdTZej43Zx9+/i60hmztAXn665NUVwe1jMxGUjEmW3JFCWe3rsNw2v+qGpv2jFwJT
 O3ZUZMBQHtiGRoN4EYTNun73iLgj/t3IHECvNS7wVRn9WFdJV4WHxzVXBHAb/MGs0nY0oLyQp29
 Ew/luipI2lfyAhgr98w0npJKsac9NKbBYtu3a9G/27DXzqkxZceMmLX2QRrRrmxoYlh85EEdoJX
 fracV2XrkU8JkCq4CzelUsCfmh32M8K9AClt02NZxffadPgu9C2c1eLmwnr4yF4hGs7T/BM9Wqk
 6Fvk+lXGEbI0kKNMWo3l1NZvdBa0KWWqbTnMqZqccowLxwUnTiHRkexKGr05foe1IsX7zDmP+3P
 gobtNkiNlotC4eBPiaF9Wt9gymDiqfZon0yG1UcVdG3AZhs5HoM3Fcw0tArc2dROOwlHJbVFDhW
 SOl+MeTCccZV/V3czdAZn2ZdrYUPwNGroQrSC1bLLMeT25hlFcfsQ4klo/1Hsq
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id
 af79cd13be357-94a82ddabadmr1103674085a.58.1796555680460; 
 Sun, 06 Dec 2026 03:14:40 -0800 (PST)
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id
 af79cd13be357-94a82ddabadmr1103672585a.58.1796555680016; 
 Sun, 06 Dec 2026 03:14:40 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384aa637dsm2168831e87.75.2026.12.06.03.14.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 03:14:37 -0800 (PST)
Date: Sun, 6 Dec 2026 13:14:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
Cc: krzk@kernel.org, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/6] dt-bindings: display/msm: Add SM7250 MDSS
Message-ID: <2nkajkwoccmbisjgpxzivsa3wmnhvuzec2ugjjcopx6cu3ngnh@l4ueysk74azj>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-4-30bdec59d204@brar.si>
 <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX7ePXn5iX2MdI
 jhkU1ach0oLSnwgtDSk06/AOOyNhYUm4lMniC6i8JoGCtiib4qczI4kUb/uAoS5H7+ZTTs02AuH
 39whIedUEY/6+Gf9DGrPdv68MTXD5Zs=
X-Proofpoint-ORIG-GUID: N-ViFkO3q94O-xN4-Vafp0EY7bLtpeIz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX4JF4Ooln/c+U
 hHNmlS5DButx7tlyvSzw6xAKHuVdAkMakdJxvYgWUvUYmPOXfJ+wxVI9YjX+1CL+PQ21hNqedBP
 tJItJ45J5pq97Pw90SgA8ivdnIfh16OFj9o1tuJKsgSOp1rAIUgf3DUAxZ+iuxg9hTTEYLd1xRl
 K1hYU1WZVvbIod+CKpUQA4RFh0gpnciITFwjagdfE0JfhJEvD4j+6ZyXCWnn1Mtvo6ScPnXlNE7
 LdSxkX4OzEvJR3Jl6A/2G1E7osniwTKEfbx0/z8XVv/Jz8e8r33gMKNHV0eUwM283rsgNSe8R8W
 BYKFU9RgrZK9XOzk5ZkqPjva15TOC1xbYs3Xa8fqrs7cf+/CwHTiwVNr9yRtEicBm42kWMw3xdz
 bNTPIi8y1V7DbODYEyVDlHm5QkWInLKJPAoXQV487PuaeoTJVlHmOYsQ5WrL7qU+g0fxPpBTwVM
 wjflAdnvP+SvwTBBEDQ==
X-Proofpoint-GUID: N-ViFkO3q94O-xN4-Vafp0EY7bLtpeIz
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1543a1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VWk5luo3V2JT8K_T6cIA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035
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

On Sat, Nov 14, 2026 at 11:17:11AM +0000, Ishu Brar wrote:
> Hi Krzysztof,
> 
> I forgot to carry your Reviewed-by from v2 [1]. Both dsi0_out and
> dsi1_out endpoints are fixed in v3 as you asked, and the tag is in my
> tree for the next revision. Sorry for the noise.
> 
> [1] https://lore.kernel.org/all/20261112-gifted-feathered-ermine-443bae@quoll/

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> #from v2

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
