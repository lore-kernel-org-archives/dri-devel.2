Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA76606A329
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ar3n5Pm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mlwe5nsH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6FC510F13C;
	Sat, 12 Dec 2026 23:18:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0446A10F131
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:58 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaYft2188448
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=; b=ar3n5Pm3E8FxTmqr
 OsrguKneedwq58WjSE0mKENurOWiU6zU3Jal7obomW0jvLpVH44YI6AB+Q5gT6EP
 rYJXEakgYgaEi+CgdjbN1Gy+1cPMG/V9XW5cABwJALT3VVIAa/yPG7gjy9CPEY0F
 5QYHhQkFKVoQSm7HvNcQhxGrtHQ0NjusQ6q1fZgX74DL1fyNj+wn6KFxhS0P4uQf
 9L79SqOTeJay22IixSKveZcuwpk8ZzhR+JPIFIqqf+2LtMTEH/KzmbTQeNmcAG7+
 qUFM5vBHI6FIiNHCd2Pe98CKSLKsat1nNZF5ZaCKHCQYqQc6g9HTG7qtMkemaXPu
 lA5WrQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1mb2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55ea8213ca4so8414431cf.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117477; x=1797722277;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
 b=Mlwe5nsHhKgS28CKRkarDMl12d1qbQ2HXoP3UxTKj81sVB/qOndjU+weF3Q+FmY0Ib
 9jIs8HU8ZUTlB3AKqTTC1TQqKCON8YXIM8+AwxABUx6KMwwvy4yk5jLMzoqdAk0iEV0Q
 yuLpI6JSytNQmgGQgtqhhuAiIWp4cprt3kR4tXWlKbnPk8O/Dza/3BVlNBv/c81+UPro
 +M9P2PT7fabj9U4ul8jiWO32TsGf0dwoixiR3LIfoJ3zP02zyF4tXSLBCUFLIBYYo8RE
 wmuMSBb32jWcKL7Ceru0lWdZPu0HsP4mVbzaFgzMiyhMDnCQlELAkAlDsgitjGacRBgG
 sv5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117477; x=1797722277;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TT+CaxSqn2Mr9S5TXAoZxD3ErdPwFQkA3Dziq5WgBSY=;
 b=xO+IY0OlaOiXUp9XRMuxtSCqJtfYN6FXPwQUy7QAVZLyuoe9aKh/mRvlPjSoQgCbAe
 6/gQs4jq/azZK22+SHCX8s4Mm3jd+MzDRRNgsMumMWa31H80bpXwszb5Di4LCzg6QSmS
 mPb9aKAbLjcCM16vkS1dJgnRAjtjpNI5R95LCho3yvl4/9lDa38fKAK6vSkjZ/QE6FMc
 ymoHpqYom5TLQ4FXDvMXArMOazBaFnMrdn7dQY37toEld16RReSnIFnpgsI0cGiqwF9S
 BZBxQ8i0J/aB4TVZGTWOsDekxXIre+A8Ce3jRVmvfCiHI4M3qVmi8KFeMwsmu+PmyoN8
 a5Bw==
X-Forwarded-Encrypted: i=1;
 AL+hErEIetwMRJMmOXGy4g/WhXEeZWk8G3vJSjp0cMNWhapz/uL6U6uepbEsdqyJYDYdEPHW5oCGG7eRPcg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9et1tA6NpitHd+kyQVTUvUHVMGi8Z5O+l1GkO9a73x0vfp7mBl
 RcHGzjFE1BL4QXNW1clbspKJZ6a5/o9HoythIRbo1S9UjIjtBubsmrZzOYTuOpNgpDr1YSBpznW
 ExUVHLTwsN76B7GjVPAaJie7WTpIu0zJK2ETT8XP89l1RyuKfcKxfXHOj7/1hEpj+AXd8GjI=
X-Gm-Gg: AZFdTZdmgKFfZF/f58AiosjGaoDaYLYeHkJf/IdQBZT0KPYzILdZPMiyiLUlDwzsL+K
 +ILpFWHQFi/L042dnQAkIM4r8K88HjCdikw6DmKrvBeGNG7LghxDlh8Z7GpzX8vXbTN1d1gIfjq
 HeHV4gCXKpw5Ms8GxZH3/isgt+HzRDpRK74Xa6M+vVfj+qBBSjqYlKIOaNWS4YNwHWeoSqSzn6C
 1okBmMaf3nde73HrjqL/LByLKJy6fKeJoTVu1IK/7522EIBXHkXqRxMCZnHGXs41lCycFRw5lqo
 kFS3n2+TFKIVRsyAEig5FKC9qap4sP1QmnB5UUsHqJbN8o9jkiIzRFLxgnkwT+iE9vwObiJ808E
 fSSjv7OruT9Z/tOttgNDwmPfPp8EH84gk8QKmwgNb+LLszKB6L7c5ShoS63TUejqGlusx0y7equ
 cfwWswThrr/0AxBZ53ke/oQQ5eyQbOW1PaXSh2A+EeYQI0FZc9Aq3DBvj0bfNMMg==
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id
 d75a77b69052e-55eab59835dmr38532301cf.36.1797117477463; 
 Sat, 12 Dec 2026 15:17:57 -0800 (PST)
X-Received: by 2002:a05:622a:3c7:b0:55d:3669:e065 with SMTP id
 d75a77b69052e-55eab59835dmr38532071cf.36.1797117477000; 
 Sat, 12 Dec 2026 15:17:57 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Jesse Casco <jesse.casco@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
Date: Sun, 13 Dec 2026 01:17:33 +0200
Message-ID: <179711279307.3092400.517920434993027117.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127210857.65336-1-jesse.casco@gmail.com>
References: <20261127210857.65336-1-jesse.casco@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0hqMgRS7AGPa
 01vwwsKSXHkcUmnON1hak5x9HtEROnNhU+IFUY6HnCpoz+5g5bmlykmYlzhxPRuruy6XGmkgzyc
 B7efeISNytzV63fdk/N2uI5nlXMrf25r7Bpeg6oUVlQPlYVHVmlWdVZZsrixTmsm8dzXvDmkvTp
 iuCY2yXg5hGWDXGvMbLq0BLlheFL4ETlEWoLlG5Rezv1ArYOFK6OoIpqodUajQoU8cyau+y4pLr
 29hwXwEkss8qdFILRIDi0AOldF3o+d0gXVwgI5awfSqvfpRQkUsnKYLr4LhTIMrTSEEzy3J0vmu
 VzOdtjP1N9dCgVWAzT1Q6P4ibE6uMXZfTp8C+5wnmTgZ3ZXlJ9ELY7AjjGG5JZddNx5UURKd99o
 AULtdD/9JvLE5KhvEsLGCt1ecoNU/wHwJsA5U+XHAQpJz1kfaw4wHC8X114VVki6/JxG7E3kISd
 aP+FOhvDGFAFef1B7fg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3CLny6pRIdo+
 L1g9AYCWBVWr7CvG3ExcLJYRKd9Z3mUdTl+SqAQ2WneKunV4vGfusiMSTqhDop6UXnNJB796S0c
 /AlzUQdpXKGTJA4L4J338Rq+fa0PwEU=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dd626 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=CdNp1lbvjaq8dpN0bTsA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: TThrOYdVoSP0f7mU-5B62tmXq5WJy04M
X-Proofpoint-GUID: TThrOYdVoSP0f7mU-5B62tmXq5WJy04M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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

On Fri, 27 Nov 2026 16:08:57 -0500, Jesse Casco wrote:
> The Glymur DPU catalog defines eight DSPP blocks (DSPP_0..DSPP_7), but
> only LM_0..LM_3 set .dspp. When a CRTC requests a DSPP per mixer (e.g.
> for a CTM or gamma LUT), any third display assigned to LM_4..LM_7 fails
> resource reservation:
> 
>   LM_4, invalid DSPP_-1
>   failed to reserve hw resources: -119
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8c2f7b2381c

Best regards,
-- 
With best wishes
Dmitry


