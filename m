Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AF1606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqqdA2EE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBcUGglD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2979B10F13A;
	Sat, 12 Dec 2026 23:18:53 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B92DF10F141
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:27 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIbVF83864462
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 J5D/zhn1mJ+rDcAwBrllxzb00JTzu7rZc0ff2L+pPj4=; b=eqqdA2EEUWeGR0Uc
 7hfthwfBHOYTuZ3zgoS5x+w9bccX3KY7CV9k7YNNcAuSOmbd0iqiF3zyG/LB7LQ8
 oRHtkXCYduveobrwdKeGF6ggoluPTAi9mQ+e9YhEAIM534J8SXnkmTJ+CaX2KYvK
 HuMzyZATfwS3YqX04T2qdVTWLMjQsv2xCH5uL65cn7iAXrsPVjAyzR1k4ETHRX9h
 OaIyvFWrndf4oMZCio0+j7KiEyqw70O4jcnMh/Y0D892SAd2sNx553K17GPL5Cmp
 akz4mWK3L7i6JS4ZYmEheYj94okTuK5fk9DB+csuP+n5Cq0qvSP7ISzF9aBSH2LE
 Pqr7SA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kj4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55e6eed6e76so62496371cf.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117506; x=1797722306;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=J5D/zhn1mJ+rDcAwBrllxzb00JTzu7rZc0ff2L+pPj4=;
 b=EBcUGglDJhgZFhRBy5/hNa0fVMi2adnAHTvz8kpRuuGobhkO554oJgu2rD7bpg6Al4
 hapmVhM5ogZ/42R/MyEfB9C0wLPmTdL5Tk9Pn4jORn2doB5tnHBJide3VG/c3C6pXKA3
 us32//xn64FNZa6qzwABv0wh6X4/a4DoCj42duMrNWvTRpwYCJlGfBe0hm/WntAnSBwi
 cyj9G3vsMHXVly6v3wgcj7UQK4e85gX0StV+ycrr6Jr6kU3oa2QUdksf9+lLHS5TLUWL
 +Z3MxHG1dRkKOxZVLDrBOHSTBYPCikBUam8jtGi6nByGFtt3NrOiT7Sg50jqk8cJlzOp
 Qf6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117506; x=1797722306;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=J5D/zhn1mJ+rDcAwBrllxzb00JTzu7rZc0ff2L+pPj4=;
 b=d6PcqoKl1WlPDqFTMbICNJOIRitORbx59aU6CtMAWtYtF+FpLJ0DqCNyc+s7kkjouw
 3TgNhr3Sz8EKFMJWj7AF/QzgAzBbRqvix4jzxn20VSlTVo43LFJIbCll4yuzjR59Ry85
 QXjLmmGwn/0h0DByu4mdWzzF3jV9VHPgLpTq1Qowhbc9P/LMW5cXUbHh/hBjTgOk9osF
 d1dNWeRbp/6wTJSRZOf4HZ5EZRnjiOHughzVOEgJSEpGF5lQNZtlJdG3fzTJ8fRliJGH
 qRssCxnGfzVty1OrqvE5IgJfyqKytgJ/a8w/bbs0MYej+wPbH5yqCBDgEoe7BEAlr0Y5
 7W4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHvrivWlK/UPnk/Ap77ULn/AfCUptlsv3hRD2mjG6DIM9dUObTALgsdRTXRiE/QXDRIBJUo4wFqeBA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+yf2YOnpy6q8UnfhBKo21TyrwjxYE4f9TI+wn3af9NE9YmbpzS
 cgBHTn/atg2rxK7uhEjmbrpaeIhEX/CMZeF+zYfHAoeRnkukSNTN3bK7a7C9KD1r+7viKWPTAtO
 HcJ/vT7Z7thsrMFwReuYUKK4de7nwQj9wg25z+mGN/2iTYDr0XON0vMzr/igN+IYYOUtkPU0=
X-Gm-Gg: AZFdTZf93aUNXADJnFbvo4rJNqLM0MFZ9Sbija4iET5AC5XXcEI6ZyoDjnjsTCnZ0IA
 AXh8jr0FrGdAgJdNOyqo8kJaFldX+UdHaXbdHlbDECGxn9r0Aw6t+F1mac/VcoiPDPQp1Q5ydQw
 ouQsHbi+rDn7A9dFW9fj8hQC4b0GigKL+WPnox3VjXJ3xLGtoRVjjM3zpe111MdK0H1GbMTKHKq
 pWAFZW7LynTflFTZKqkr/RygWlmdaAawo8MeHI8hJ26+NoOu7Jf+kBy0aepoDhZH+rcWMTiawZB
 Yh051yMqzKVBiNf9c3kEtvBOiZiivQrfaI7np2EUkhdZmwuwlr5n6aDIWF6K8KJyajKMaRggl2U
 zbwLj6U/YCwFJpcLRKbe2uNqQ5Z3DXj1p26PjzfATEHA7LLJCVV42hpwv5lGpRCVB298b9ixwgj
 VvS6QPcEes0d5bp64wejEB4tckUoC95vIoN+9OKTI30+iXzhtSIDdqZUdsjbrYTw==
X-Received: by 2002:ac8:598b:0:b0:55d:385e:2817 with SMTP id
 d75a77b69052e-55ea9d8b9demr43403521cf.37.1797117506156; 
 Sat, 12 Dec 2026 15:18:26 -0800 (PST)
X-Received: by 2002:ac8:598b:0:b0:55d:385e:2817 with SMTP id
 d75a77b69052e-55ea9d8b9demr43403241cf.37.1797117505730; 
 Sat, 12 Dec 2026 15:18:25 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Vladimir Zapolskiy <vz@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH 0/2] drm/msm: fbdev: Fix the framebuffer pin leak on
 destroy
Date: Sun, 13 Dec 2026 01:17:43 +0200
Message-ID: <179711279316.3092400.1977189902409850872.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126170535.361985-1-vz@kernel.org>
References: <20261126170535.361985-1-vz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX4fjJ3+ttIA8l
 6I66C5oLuXPulP1mKnvBdLCSdajaO7jd3iJEF9AJeHIjINtNvbW37a+3YwQrWjSr5HI4AMKlVUT
 pptkxXHs2dlc7B8Pl/i6gQ2tOfffCOpKs/xI2pvTE/1u84pqE74fRFl10QTaKgoxL/P3E4hFIvR
 h9P4HDz1G8mYoJNa4TQ25BS8ng6B2mAt8bUiqV31JUUIJlFsuhZqhxnDwtoKdMtSDYcRsxtaXPT
 d1p8MsexqBx7/72Qppr0gR8B0bjKKPHFqEZ5zwCm9tjul/HDqdeM0Dp/svacoqdNrxLc7hsp/6n
 5WKYQkuGbTLwkPBjc1hw3MPHoXh/rYKGJ+YIhFrKLKIbyhDm9HO2ELQKAo1B5kMVk85DrhGENKC
 /aeSPWqBwFyKgaintc9jk9zO1izWwTqHBiAuXlvSWNqn0RexgtkFLF9gIB3awVZ3Igmt7rWfl7q
 Mpdy972Jcu9Prb3ft+g==
X-Proofpoint-ORIG-GUID: Gi_tBgSP1T6PupnXjM4ZgjESGNcP19MP
X-Proofpoint-GUID: Gi_tBgSP1T6PupnXjM4ZgjESGNcP19MP
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd642 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=_vSSoAPlqSd2t0FhW2oA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0eWaKzu3wZh1
 bg28CcN5jo5/rgJvo5TTzoA4bni2MC0W57Aosfi4JDnCCn+cwxX0Abj5TBfMskEDHnu6e1pViC1
 yhOPNGuCP+/e5++5oc9xkX/iB+M3dsY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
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

On Thu, 26 Nov 2026 19:05:33 +0200, Vladimir Zapolskiy wrote:
> The fbdev emulation pins the framebuffer buffer object in the KMS address
> space on probe, but never unpins it, and the buffer object is freed while
> still pinned, which triggers a pin_count warning on unbind of the MSM DRM
> device, for instance on removal of a DSI panel driver module.
> 
> Vladimir Zapolskiy (2):
>   drm/msm: fbdev: Unpin the framebuffer buffer object on destroy
>   drm/msm: fbdev: Add the missing VMA reference of the framebuffer
> 
> [...]

Applied to msm-next, thanks!

[1/2] drm/msm: fbdev: Unpin the framebuffer buffer object on destroy
      https://gitlab.freedesktop.org/lumag/msm/-/commit/c08e61684c8f
[2/2] drm/msm: fbdev: Add the missing VMA reference of the framebuffer
      https://gitlab.freedesktop.org/lumag/msm/-/commit/8b928c37949a

Best regards,
-- 
With best wishes
Dmitry


