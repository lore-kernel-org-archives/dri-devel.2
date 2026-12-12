Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029B2606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NJWo21Ih;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iTO5A86S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 249A010F122;
	Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9893D10F12A
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:07 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIb9m34141843
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=; b=NJWo21IhM5xp6dpD
 WY9JOMl252VfadWZviT/q3pW7rYYj2+PZsyk5FKDbYqvgEPCxJMxshU7RIbgCv4n
 VRNgOCCYypNqMyggWa+/OWKo6bitb7MkfkygKPNlbtzck5nJveDHDPIabWi+YZJA
 4CduF9w/jbC6LRWFaj7+MpxL6IB3VsdYk+mOq59XrRM0C7cUTj5YCk/3XO8Gzuj1
 kdUqypO/8p3w3MEpOW7WH2IKMpVZCKnhMWuiW5ZzVcqBy8tHX6DTcSvrxWj3DDFH
 AeIw3Mz5fIPLvltI5DMnM6L8DJ/4z6W4lu9LX58opUOqjR8yq/7NxghGzJw9qKst
 y2bZqg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31kyv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:07 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55ba5fccc4aso53227031cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117486; x=1797722286;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
 b=iTO5A86S/6dLS1uSxTg+LXzMt0b03DN3O1EwGcnecFEskp5EuyOqOckq0KWHWm/Ult
 Y2iU+T692zYyBohbMHrukw/IZZVDVxYL9BRo9nSmHEcMS8eC+8BGvaQHea654WcUykp7
 XXoz+cs0ua7iJD4fI6FdL6ik4rH0QRy5F5jlm5zDd5PNJ47VcWLIpiDSD9M6KzaPB66U
 hCvvwKe8IyPeFNBRSdKqvm7auOBl8xgBKoNSma+TArVh2kMhMkeqr/O+/WBsgzofy+IH
 h1sARvcH4MnU7WcbIVvbWDKoqWGIYpptt1Z5Ae45DVT2nWa7RF1+y9hE+hDRbI4s8r8w
 fuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117486; x=1797722286;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PWQQwtZlq6eHCEmHvxHfQEDxmKSd0snvn7R9sYJkWu4=;
 b=kkbJ/QBG41cnwybElexnXV8AmayNvLlKf58jSk0jMZySm5WdwURMafAWb9BXzz/QRh
 1VVrln0/02sISBRuZtb3m8Bf07cSX1D5HGEsl6+fRaoq5b/FNuvrEDipZrCV3T8WhYLi
 yZ10KttkLFz2mr07KxQAtH8ELuzTKiawvHiEel6Ar0+OE8XOczGxg96J9e7uGKZmxasU
 12aP39aPo0BIyEG1nOD0I7NT4mVYNZVeYiM3GG8A+tX2gVxoKGKOOLhjS66JZ8FFrAUQ
 xnU3BaGKEUbpoqKIzS1DX4bTZQ7xhC4IohNiU1lOJs2JepkVHMz4L3rsq1paTMWC3MaG
 qBPw==
X-Forwarded-Encrypted: i=1;
 AL+hErEkTzy0wqNRYNypqq3hd5cBZ5Q3l/URRP723sH1/OTuiRp20mtj9zg581MOUAefC8cmEgOBlB7E1Qg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ZlzJf3fnTV1VDtFz9vKxPXBBOoqlruF7+erbNR+R8LfNRcJLf
 OoJdfGBpLXOZYQfptwpz5Z86fujkzZyUre1N5pya/E0OwualNEVpj7ZTGDV60QWekMOz+1iqMUN
 kYbt55UXzugFHES9Kyl2cWa53eulCUjwfjdzfKcMcpIhDmoCI6PWJACVWXxRLVb97NDf+0BY=
X-Gm-Gg: AZFdTZfX2p1QQ5xvoGB16vrTHp7FXokGvSPZHRloJkh2XYyKJZNyoydKOv43bpFRKli
 CMvwgkyg7DhEWkalvJRFpxLuW7zkegRlH+a2P7yYTzD52wBef/vKrYujOXMNQwFjxpjQANSVX47
 NPjF1sNCiPAynqYbC7pTPZNwOsdwv5pdy5AFzHtJnMBK0cciJ6694UqVOHN0ceXYuX1ZJaQHpVn
 3wSuYAY8aj7+XbHZOUIVkBizzW3WikyXnzOlry/j0ICLxfHNDrMPF6Ximuy3Ha3qicjzn5PlZbM
 J/M4ZdQsBISFCHlSLCDdHFvF3BnDqFFzRhXYeSRprcutpqAvTd6zeXO/KaU1UZZD4E5Z6FTFMQq
 vE6LPfQ+JHXXMfXVfyu+x2nZvTLXvJ8KcK4cET7yAymOJ8erBwWNGrwURbN+1YINB3AWbUaiEX2
 TaqPlaA/IX4VNRPqBpDDUSFFhGxcrM3d4B/sqgwYP81G+2CX0OSawQcOCtPrHUDA==
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-55ea9d9fb5fmr44666361cf.56.1797117486014; 
 Sat, 12 Dec 2026 15:18:06 -0800 (PST)
X-Received: by 2002:ac8:5a07:0:b0:55d:34f7:3d19 with SMTP id
 d75a77b69052e-55ea9d9fb5fmr44665961cf.56.1797117485590; 
 Sat, 12 Dec 2026 15:18:05 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] drm/msm/dpu: fix pipe ordering for source-split planes
Date: Sun, 13 Dec 2026 01:17:36 +0200
Message-ID: <179711279338.3092400.6855722388820782859.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com>
References: <20261010-pipe_order-v1-0-9d8bd29fd78a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: zS-WffYJ80lSPFXuTW7unpSQKCvcnpzo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4E4wWIMXLqQW
 s5wo8MmunESXf2a4sT3PZ0ufFGrVe9vNDPc63zuFpxlyopCVyfFij/f5idNquFxYE03c5VwmpLj
 /w/+3IIL35BhZAMpoJ/wCi/w3yPiIQ9Skk+G6pvwLaTzh/aVvrKiqQ2HjglKMLAbp0lWyhMapOg
 CHeiF1lkRiBMWwB8ik6D5HBqoBGLcIb6fCadhbHgKYedwNvE1AFEgAFInoBx3Lv2zlSKKwi228l
 QaPLPauOibTZQ2kd7Suwb/eCxY+Y77JL9FgAA5zddztpesbIW8yMkSvYKNEfl5kIKVsUNcSt+bl
 h4hQV+zcbOWK1B1XQB6hSBc7DxJn2uQMvD9QPLszx/84/5in9AC0ioN9o5EmgxItIHJTwNnaBQA
 lxM6B0LUVGTfcQO15qXrvpccL4u1Yve/isJL6InG+SRxaJjgu+a7ujgHfx/qEKxM2iZ0xfiSfpP
 To6s/SkiV69agxVyL6w==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dd62f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8
 a=qhrKElLkX85EGPOKy8sA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+Ftclu/hzAXr
 6AUm7WMs3SB1v4b66031MMrugyxiB0F17g1XlCgJUA3OxEsfzxGjZpRGywMmH61z5Dbt+QrBGch
 aDrBOgsfky9nRQ35KqOV7o0c48vrpRU=
X-Proofpoint-ORIG-GUID: zS-WffYJ80lSPFXuTW7unpSQKCvcnpzo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 10 Oct 2026 19:08:20 +0530, Mahadevan P wrote:
> Virtual planes can use two SSPPs when a plane exceeds the single-pipe
> width or clock limit and parallel multirect cannot be used. The pair
> can contain different SSPP types, depending on resource availability.
> 
> This series handles source split ordering for those pairs:
> 
> 1. Keep the higher priority SSPP on the left before DPU 5.0.
> 2. Add the SRC_SPLIT_ORDER operation for DPU 5.0 through 12.x.
> 3. Program the order from the destination X positions, clearing the bit
>    for the left source and sources without a sibling.
> 4. Add the operation for the DPU 13.x SSPP rectangle banks.
> 
> [...]

Applied to msm-next, thanks!

[1/4] drm/msm/dpu: keep SSPP priority order for split planes on DPU < 5.0
      https://gitlab.freedesktop.org/lumag/msm/-/commit/e79dd7ce5a14

Best regards,
-- 
With best wishes
Dmitry


