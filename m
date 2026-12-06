Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6C0606A336
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ooRYNT3v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gLjGrLjH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81CCF10E0EE;
	Sun,  6 Dec 2026 10:25:37 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F60410E212
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:25:26 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6ALTpG4151568
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=O7Tf34fw7TsOgdGgNfoHIlcp
 k6+RFWUpQwvCzpasv8I=; b=ooRYNT3vmOmtx5mskXGPTecD4cb0iHUTX5kRm6rZ
 PkcvYMvba6hvhiLVanAD9D3QWaD5Is48ivJ+dXGTbGeFaYs7koDc4xBb5qu70dKc
 qpFzjELgK5Bfoo/6FjyFF4qEvbpbX9x/eB7XISWSrXqV0k1/xBYz5qeR48w3Q90m
 MRuYoTyWdXXLNC0WVholmPDZmz2St8dO7N2CXevBbqKHLkK+gzg+qKTFhDE+3ovH
 Izbm3sBhDlfhetf/t2v8etSinNi6oGqueyN6xIXdNiTiA59tjwHeA0ioRI8o6oAK
 8v+DDowzSdTugSMOLsrhZFLhhWaBKVtwzXqS6LQiTSEvoQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtkb2a-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:25:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f20addba1so379298585a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796552723; x=1797157523;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
 b=gLjGrLjHRPCdi7B7fwetWK+AF4oVT/DgKfp/F2PhiCsadXFrTs9nubNZ4VBGvQX5pv
 6nvXe56M1HGxkBoqEhIBV6VIN1kmrenZzsekW0M78wARipQpMLIIEvj0awXVOa9aSkgY
 Z2VJpkDdTce6C+/yUPachHzRPQebaHbiobOKh+K3wpnNdw7u4RI+fBba1cT28Z05YsBx
 dJ3Z+isld57gUt7393Xs6BJY7W3G9YtdGy9l6q67iYu4yqBNNtUJ6AvPSZmsDJ02/L0e
 UH3wwsQz1J/VdSTvnvytW0X2OKmVcgx3x/0JNvejxNw1Wq9jsH/hUWg/2KDCvysjtn8L
 HkBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796552723; x=1797157523;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O7Tf34fw7TsOgdGgNfoHIlcpk6+RFWUpQwvCzpasv8I=;
 b=X8aimsaRqf4lrVyn3Nf5fOF1KE67sPZ0I+u4M7I+/TOt17N4Zl8udpA9fZPRFTPBm0
 uOKZhNP9RCUpvT4xvokj2KfFsrtBWuaBSY1P6r5WrssWpM8fh7rSK7pVSOzkhUwzDoA1
 pOlnZnnWKYSWHwvORdVZjR6QWVHl/qWGwcNdp9qHB/kX8lv0EmZ+JA5nk6QqlmHA8pvs
 IaNS4XQcWUSFTk90YB0Eha/9dUOPdB49DXzY+o8iygrpYJfHv4qSlIosxX2o7NPMA/QD
 +TlzPklQ/IjPtbECYZuT4F2tkRm0wsEPiVSJmntJVhomeuAH8NKxxDRpHatQjqjDjkL9
 EJvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHXqrlU1ogs5ItL+lbdNuQufB+rRq7UhC6a2fm7/nwPXoHZilz8TsYtSMwbckQmCeueMuX5+ErNnu8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/4L40uEP1/OGrp386lRMVb4ZoWRaOXRghi6XgozqxO3012cYA4
 j1h6/6gjz6HNnd41Nt4wtyruKKc1D73ILEwTW+wYnAOZGjZd9FJDe6HFfx305E1KMANxEfJXmVw
 YIb/KY877Lj+CCWACCZg36SCe2WqiHLwajwjK1hW1riVbiQ+gQ/K0hmihW3wluQyU0cbHHVUrsZ
 dT1Xw=
X-Gm-Gg: AZFdTZf4W+fwfdtbIuyhlO6k5lE5A2Pse7xQ9Hd6vzl+cLqJI3FXt97gn4MvCFUbn4s
 abvqgWJQ7vtb9UJ2qZ6zjx08H36YQ6/h45p8FMKcGnAWaP8HckOJsn0/dIUdNI+rdzjL1r3wkpG
 7n5HvxDko6Hl0xBhZXiIhNOYKysIlcvSGfqva7Ckk0Z99WPDrLRCBLju1a2/BSSGsA9TWWCD/QD
 ZTIJ75BgBFsQcuAilik1hNuP/rZ4KFaNMckzeQvsXmTIdDb3BG6V5JhJr8BjlZUFPraeuJA3c8O
 /zZbjRNA/XwFvPEg7+OWkaG0cO2XyykRXxKB6F9+y7/lIPysKZJWJRfMW2xp3tbsf2qk2RqgdVo
 yF+PsPXPk2o0K/0bIXjCrS0QCLdNvU1U+h6asRB+HkjDnSusa5gcl0gW4iHn0yPRIEFueHYwKbN
 EKeQLoCeQN8UuIBYZGPQWGFg4vsjpcrfuKUaglgXjsDVIfqtltS77yYFv3wndu
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id
 af79cd13be357-94a82ddad0emr1142041485a.59.1796552723417; 
 Sun, 06 Dec 2026 02:25:23 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:949:7759:7fa7 with SMTP id
 af79cd13be357-94a82ddad0emr1142038785a.59.1796552722955; 
 Sun, 06 Dec 2026 02:25:22 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c3913ab16asm1099610e87.28.2026.12.06.02.25.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:25:21 -0800 (PST)
Date: Sun, 6 Dec 2026 12:25:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] drm/msm/dsi: implement transfer_batch using
 multi-packet CMD DMA
Message-ID: <3ygu7u2zgjay2srj7o672umfa5fvrdjg4uipnfzl7clfntw3qh@ssa644f3pmhv>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
 <20261129130026.581466-3-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129130026.581466-3-vlwwwwww@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX1Z/kRsPNNeJv
 itsYuD9a0MqSmI4EsyL6Ft9Qtnd4AhqGhkWN6cT5GNNZXcwAajsKKndA5iwqQ9BT42ecIeJzSAz
 A/DMlE++ozfpLD8gYk21PridlNMZxr3x5YNmEXSmdVSp/HhBSaP5HOdzC4OXXMO3a4JVuBW6Mrm
 hmGfDL0QAGQUfue/byl1Qij7QY85NDFTSwn9fgxxYie9fkRGzuZvCuIiSU87LfhR0f93hZARcWi
 Ie1ntfHUxx7VqxhU9nnHxhFwQM96Lvv6VECpuj9BsS32PdtE3yZag0RuQ0g4LZu9LEQ9Sv9TWW8
 UowvUkkT3fBB8woksWVH3DOtx5zaVRd17Cl8T/UrCxBgcRy3x+dzXW+rzMFJFAD0a0rfPTKqjOD
 QjRWuFNQ2nPQ+xl01fhHcu2vw+F6Ho2BsYoIqxG8v6HuB9VIqwJtfkL0QuM9d3eVb6I5E7VEVEV
 OsuHI+ytKDcmFgE9EiA==
X-Proofpoint-GUID: 0tDcYrS2KAPXYVlrpPFVHNWNeYSOlYdf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX1FcQklUZn8iV
 eJMfNpCpStU5LMLox3Buz8JitYyNc8Whqt1URBzeyWtBhYmqsR2Qo958/JLYI42TJj3xu2fKYj2
 QBTy2fcOsWwsuBk0X1c+9R0vihJcvqI=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b153815 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=hD7W4M4gMzzrtrCYOTgA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 0tDcYrS2KAPXYVlrpPFVHNWNeYSOlYdf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034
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

On Sun, Nov 29, 2026 at 04:00:23PM +0300, Vladimir Bely wrote:
> The MSM DSI command DMA engine natively supports chaining multiple
> packets in a single DMA buffer by setting BIT(7) ("Last packet") only on
> the final packet of the transfer.  Previously, each mipi_dsi_msg was
> dispatched as its own DMA transfer, meaning every command in video mode
> paid a full dsi_wait4video_eng_busy() cycle (~33 ms at 60 Hz) on DSI 6G
> controllers without hardware DMA scheduling.
> 
> For panels whose brightness updates require multiple DCS commands (such
> as Samsung S6E88A0 AMOLED panels sending test-key, AOR, ELVSS, gamma,
> latch, and test-key-off = 6 commands, 80 bytes total), a single
> brightness change took ~200-230 ms (~4.5 updates/sec).
> 
> Implement struct mipi_dsi_host_ops.transfer_batch() by packing
> contiguous write-only messages that share the same LPM flag into a
> single CMD DMA buffer (splitting cleanly if a chunk exceeds the BLLP or
> TX buffer limit, and falling back to single-message transfer for reads
> or empty messages).  Tested on Samsung Galaxy A3 (SM-A300F, MSM8916,
> DSI 6G v1.3): backlight updates drop from ~200 ms to ~35 ms (~6x faster)
> with all 6 commands sent atomically in a single VBLANK.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  drivers/gpu/drm/msm/dsi/dsi.h         |   4 +
>  drivers/gpu/drm/msm/dsi/dsi_host.c    | 187 +++++++++++++++++++++++---
>  drivers/gpu/drm/msm/dsi/dsi_manager.c |  40 ++++++
>  3 files changed, 214 insertions(+), 17 deletions(-)
> 

Acked-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
