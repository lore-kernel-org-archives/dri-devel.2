Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246B6606A336
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=euZtRjAT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hc0HwnZc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78ECA10F12C;
	Sat, 12 Dec 2026 23:17:59 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4748110F119
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:38 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIag102774306
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zfZkxkjdUugOfv5X/UKndA1oiuEJlsJochYo3vGRvl4=; b=euZtRjATIsTgjWRd
 d935qvQ+z4/H3gVornkscTnNnQXcZaMq0fICOLl75EFUmbbBqQXt+zZJJE++69Vz
 Xb9myzDdjkdNYRrjOnqwmWe8QOoRiQsWbu/fmHj8lM6UrkOA6Rpt/dA3KVPsElpc
 JO6W7nPAh8RX3pfKxR0mlpgI4wP9QE4cW0ZwNs5Sfonb28mQeUW71JQUCH+gQbl/
 G0v+9CNr8RLUd8IEufltxtg/nVDZcy75+oVhEarK0fzJhVyVPL5wWoY3dG+igDH1
 rQ83dzaeSNBJNyBLESKR+7WsAVMcxoNAZtt0orXE422ExAgwHZbat1bwqKiRNxZh
 oteqbA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqsm1x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:37 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d2c49c3d9so32063791cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117457; x=1797722257;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zfZkxkjdUugOfv5X/UKndA1oiuEJlsJochYo3vGRvl4=;
 b=hc0HwnZcmOkMwuZ7tCt6jb6wEraDmeW5jXEe+KQs6qzGpAeEuGdOQbB5r/XZoLxAYj
 0brsoLtWUGDGTLvZ0wzmXz8mgeUhi300p8MfpPnKAHTIpcPl0gzknXsVwbeZz+G9V5gd
 RsS6T35f38fKNjeIxsxP0RCrvZDWSHfQJp335cme/a8ynpXClISHblFQ4NKdn5CwP6NE
 rceww9+KRirwBziH8dtBXyufRiIxgD1/g/tPq4bGQp+aKAR5Gfj7bVJ4m6SmcdcYvNVa
 TXNlHqQx8P3ZznbZ/Z+LRct8OscrTjRZq7DqkqvoglhEFM5RJvol8A8RHsTRcJc9KJfI
 eV3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117457; x=1797722257;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zfZkxkjdUugOfv5X/UKndA1oiuEJlsJochYo3vGRvl4=;
 b=UNR3Bh1VGgQT5T+rt+xhTs8Zka5C2Q2TvWT+Gb40hHChQzJTbpa4/DgZpvFHwYfvz0
 Q/E9WGVJV6I7MiFzISUoWRKh9YnMFOOU6UkC+aOzIjSmhqeZqWXUI9vQbQQ1qGcspMqF
 0vAvg6QzJ/VDYHLteObCBIJEmRDBRcROniWP7MEEKPAe6tgw++3ZNaS0bWp827asmOBQ
 bcC6JTpQ+dsxKkbHNOHQKpO0AD7E0Q204y9iLCK4cWWiG+7XJsob6Ys/Xmc4GHZRrLns
 +b208B8v2bd+8ufC1aTnu2nBhT71n25JWP2jDibL497dnvuacTmucXjnQibTZ1szQzfS
 yopw==
X-Forwarded-Encrypted: i=1;
 AL+hErFPJ662eYHHSEYHjkNL3dh6oQbruD6z1XDGYpEG1WrY2urMSz0QUQfoF9NVT8W4z2DcG4WVRCXTIy8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8zN0RhIf/HySkIUOdYTuoEdX+AUoqAniJOJJ08MKk66BtzlPHr
 xfrS53/1ERsQLT7U/t7T2reEWO/IKB16EBAbB4OqRRLyZefL813j97H90XOHoMRVtr8Bc/Ovhmd
 mHFsYToOFe93o6MLkHf6lqy4Vyze/BBKME7uPfZcXFqtwwaAEx6RVCn/yalS/yiI+J17bnCg=
X-Gm-Gg: AZFdTZdbr0Kfx3Jtv5ckH7DAwGurDdG7BHKwsFoNAH7BUfb71E8T23Xtc7UKL7cvNAo
 lMhq7bfmmNzYxY9jdJKja6HWbTLwlLH8/gXdoeHYfq98X9kB9UjAUoUH7kgqMv4f6BzFhiggq6Q
 9a68KTYLuu6esLYWKlcDVlSOVLHDrQYg69O3zTg4/svW6/XIfU5oT12ipHMQOddn7Edf/HiBULV
 RDllawRDOcBEbGcH9rWEvNSidpjZ0KGXHFsdk+gHLKE1zdVgNYf4dIuDGJZuG+ntrmuGmWVUill
 bOh6NJ+JXHMUJcIv0WTe1n+D9XA/GNe3OlAaMffaNvO1AsLvZXGuEHD2VDyRVYudDrOM1Xnrt9J
 1trLUS0oTOd/4LM8nH8K+YanPsnpBlEDrq/VBYSQOfRT1qhcKo+Tne+EQZ/YM/zWAxjJlSqt/sn
 TMGfdT+mr94fhoh6+BOMcLh1ZV/SV0P5hM4e91x//J47s9z60RQZDEdC6fkJcHgA==
X-Received: by 2002:a05:622a:451:b0:55e:af25:34fa with SMTP id
 d75a77b69052e-55eaf253ea8mr23427801cf.10.1797117456550; 
 Sat, 12 Dec 2026 15:17:36 -0800 (PST)
X-Received: by 2002:a05:622a:451:b0:55e:af25:34fa with SMTP id
 d75a77b69052e-55eaf253ea8mr23427641cf.10.1797117456093; 
 Sat, 12 Dec 2026 15:17:36 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org,
 Anton Protopopov <a.s.protopopov@gmail.com>
Subject: Re: [PATCH] drm/msm/snapshot: Do not keep an error pointer as the
 atomic state
Date: Sun, 13 Dec 2026 01:17:25 +0200
Message-ID: <179711279306.3092400.295923990357520857.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
References: <20261127093052.1338722-1-a.s.protopopov@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: k7Vw6DraPKfKwTv5RAfED_lxhl-yoOyu
X-Proofpoint-ORIG-GUID: k7Vw6DraPKfKwTv5RAfED_lxhl-yoOyu
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dd611 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=bSuD58uzutuf4MaA:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=e5mUnYsNAAAA:8 a=ae0cUQZ2LrffOYrzYW8A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwYgwMiDDbAM2
 qatfwrRqz2923QnSMpldRsdHgK+uM54FLp4vUtBLxcrbR2ngkna7BNardoT2si4e0b6jBd1wnX6
 d7NQt0WSr6IcvA2HrC52dcvSZbidbAo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXxvKbb+m0Glcw
 ygFEnOCSSesiigwW2DmazGIoKNW4TstZowDWJJZcupLgyBIiiIewCw3wNI8BiDoMcGzfHh5jY9X
 keP64PZqK4OEF7gdqcMphUJxt2woP6qnxWCe4kbn38ukr4PTe7giL8OkFf8InkXZ9SLBU3OTdg9
 2Hm87R44CkJcIk1D8Fb2RCEwk05IZ+TtQQVhQgUGq9JuJMB8Cf/Qfy1sovjNOQxYejQuxGtzU2v
 VmpVNapiyn+4laKMn/zn4jv0+Rptm/iOScIsF74C7GZMalNunlaXRyK6CpMg/DKch17nqgH3N8g
 X4Da7yrraNqqpz6ErUoa3NxEMfr/uinFHPJj/xwo9J5V0Q4/vy5/uTZKOcMb+h7OjRG95RTLQXs
 FkSvi1IuT7TSgD9BZd4Kd3hFxj98sbkGbX5xcthu4I13YxuRg4VjmGyu5YbfgcWE+FfqH9tC1DL
 UVIFOlnOFfoKBq20R/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092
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

On Fri, 27 Nov 2026 09:30:50 +0000, Anton Protopopov wrote:
> The drm_atomic_helper_duplicate_state() function returns ERR_PTR(-ENOMEM)
> when it fails to allocate.  msm_disp_capture_atomic_state() stores the
> result in the disp_state->atomic_state variable without a check.
> Later msm_disp_state_print() passes it to drm_atomic_print_new_state()
> and msm_disp_state_free() to drm_atomic_commit_put(). Both dereference
> the error pointer.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/snapshot: Do not keep an error pointer as the atomic state
      https://gitlab.freedesktop.org/lumag/msm/-/commit/e59005083425

Best regards,
-- 
With best wishes
Dmitry


