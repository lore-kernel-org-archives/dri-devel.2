Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF07606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C0ftncvT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c0mYZ0F8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3615F10F156;
	Sat, 12 Dec 2026 23:19:05 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21E7010F145
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:41 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIannA3103872
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=; b=C0ftncvTWNcrh9aV
 J+5VePh8ox5Vs6mFaku2B8+jexuuZ54pG0d/Y5vOTkQuLDNcQsZ1l/3+ZO27VpBN
 HtbbfKd/vMTtWqUX68zJu9tr2bsTfKILwZijR1juKIVTl0FQLpXv+uDm69KRPnZb
 nSt53K1poy72F5/2e7zND8IuviMwZo3SChnLE9F5sY+715nB0CGtounNaW8Bf1+F
 /RCC1AYSMH5Jr6vcuVxgNG87YIPpR1dxt+igHqcglWXMofxvAtoEQZskPi7VOXFG
 Cb/hmhrtnsq2bGImgjzhKQswW9gXjVyVqElCGOWuN75bKHgQUNvKBDkwVX5JIBkF
 ZvHigQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnsmvk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:18:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-537548d4bc0so58484941cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117520; x=1797722320;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
 b=c0mYZ0F8i8IFcx6TRQRDFZpmiBDdqHirvlg1TuYusNQgdZo+F/DgvFIqUFBkGTAiLw
 P4r/EP9iyZOAj3Uxmc5QBrSlHXQNuMAVuVXt9j11TVBOht6w9qdp6qPdULv4ASDbPLLp
 Urzz0QnglmZl5MZGyDshzTi7O9DrNsOCerMwkeKbbcQ6dEAlH9yOOI4eatujZPXpUkGq
 HbEO6FjmH+lrK/n6M77KUNejLsFxaTPfL3gfioU1BSqZ30XnexEWNsW1yK6lA/7DnQvv
 efgBn6yM46iq9s7U+bh01FNtK2Xck1h+6Q8UbY0kk3s3Lbg+gGzS9D0alJPKxg8qvfJG
 0pCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117520; x=1797722320;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ThG8xGm0O+k9hW2HGxDM1ynEhSOvPlDqPeXb9smYc64=;
 b=fea4PStSKfSWBZXi/IcId4y29+q2oVUPzj41OqxFY2u+hb3h0HSY4UwnpL9tV+IPwl
 kRwdyc5Zj/HwEu6zACS+rTBf5tiBiQiIgHOgQQsaFB/g2zPh7GcQ9S8p/056X9JtlCqF
 WaxTszrIs7Ux5cI17XaTgmJUYxUdrOWehSN75J/cDk6yUHdH7zstmu5Vr3itHk8XJUA6
 33nXqXO0suInhDjYzw9+3l2VKo9PKCxrVpfd/LiKHxbmWEQHasT2dyVYPWTqPEzxrHND
 ILfZ/DinFtNc8ery0XvLMEuZehEnekPJlmDWQnykUqOBr5YJzUHG0XaXR88krzevy8cB
 OfJg==
X-Forwarded-Encrypted: i=1;
 AL+hErHraWP8Dhwp6nxYBXCLRS+d33RrwJ2ds3dC2sSwuBnXMob9bHuTxkdFDSPvS3KXmTQvgOMiZ9v3ZQw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+blyH04vjT62yD0XgOFCw3TZ5E0zKUmIQ86jsIdps0SxSJvs+C
 yLeaEj762qljq1qWHZQQ9cGNfXW8JVpR85EBH7Kga/y7VAbjtk8dJktXag1pyjAI8hZkfAGp+TD
 AwpY7nR6tIKhZh7xDK3xui63/XuT/fhcUlKanWntkTfN6yaxcjDFtyi4vKPDRKjaX4wxt2mE=
X-Gm-Gg: AZFdTZd+UWBZ7w3ZdHuAfRyY/rv4F+dEpWqtCZyeWnn132tBITalkpmKylRqb5JSEkq
 9pgKZXLhkx+6tPvEL7N64/WMk44eg5J3hxwOj+zU925jkcGZx6fFeDPT0kHFWhQSZbjFCiS0/01
 PePgeuTgVcqbi+aFbj1e9HQmKK06WT/snhq3TZDuyjII1+7DsGfKXsta18PsSQJFz/01dWdsyEt
 N3CTL+2kS/f1eTpg35gOxU+26AxYzKb6ZH+mqH/8ePlkEhEQBXA32qrAJqi3mRbgAox4CqU8QmQ
 HQWTTqzVkMQplSJ66Pl2MBOgwT35ARYI5JWM1csi/3A8CAkZOOKeSLWUHwiVRn1xyDqrvMeU3Hw
 MJSU2/hJl6kxA0XzDiyTqVwL4EA0B400phJkTHh57BevVJnkzo/ct+5kwqVIqZ4mEw/rwQd4fg5
 4lRmoNQVE8rnordaOvz872GCOypYFrksCgz9To3OOqCgsYVfF2kTlteHsqohDe4w==
X-Received: by 2002:ac8:5e52:0:b0:55e:e89:9d79 with SMTP id
 d75a77b69052e-55eab5c43bbmr42498811cf.52.1797117519595; 
 Sat, 12 Dec 2026 15:18:39 -0800 (PST)
X-Received: by 2002:ac8:5e52:0:b0:55e:e89:9d79 with SMTP id
 d75a77b69052e-55eab5c43bbmr42498431cf.52.1797117519072; 
 Sat, 12 Dec 2026 15:18:39 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:18:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Zhendong Liu <yzddmr6@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miaoqian Lin <linmq006@gmail.com>,
 Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dsi: Fix double put of the PHY device on probe
 deferral
Date: Sun, 13 Dec 2026 01:17:49 +0200
Message-ID: <179711279322.3092400.12305955065453121556.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-upstream2-msm-dsi-phy-ref-v2-1-be82aab71166@gmail.com>
References: <20261127-upstream2-msm-dsi-phy-ref-v2-1-be82aab71166@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8ooajef7j7Eh
 W4hABLo+c6Sg2oGsWKrsMXxqZRpV/nR5vEHnmVwibkjzvoEIB39YmXkoEnM+FFyyo+Alsh/2PWr
 aZnJNBts1sQBNQl9MMkopJJ12K5nwI34mF6C6Bt6o1N+wTn37a0EP9H4vhfmMNpSiylKUIKNg6m
 5sI53YcIMR9T8HVEIeveY/ZXdh1CPP7IaFEJ6p8lphpy2Nhv8xiU1W5CBsr5qVeJKwGtdLIf378
 b+y86u3BoYgRM2vuRK9DYI3AW0iNOzaf4Bz6Mpeg0EkyTb1nAWYQCj0y/MkyR0BxSvaWIUSxrnR
 qD52im567hAHBbVL3zT8k+rVf7VeKNKEgViX60CRQV+fUysBB2pf2c3qScXfv+vkjAzJOGdFOx/
 a/Q9TofHv6rQ6JRYRht8rwOZeSDYaGFyxGb1ubmkNiAeFbx9M8VlDF2WxE2EgiqYCkElUqpoUOL
 faC+4zEQyuJXem8Rn9w==
X-Proofpoint-GUID: phe8fB67_Y2g6IK2WjuZlMr6gsGznkzJ
X-Proofpoint-ORIG-GUID: phe8fB67_Y2g6IK2WjuZlMr6gsGznkzJ
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dd650 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8
 a=oPjNpEVOrg6OkQjzHwMA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5cbye3nu8O/V
 sLdj9tVM0tNSCePdxa6uRYGRaSrvOzkLk2DXepoOP+9OXiBZgAPIBHY9cX/fGsyiIogvZehHG5x
 lfGIV+x85m4XyfW5y9+UZeJD9AlOFuM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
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

On Fri, 27 Nov 2026 23:24:37 +0800, Zhendong Liu wrote:
> Since commit 6977cc89c875 ("drm/msm/dsi: Fix some reference counted
> resource leaks"), dsi_get_phy() stores the PHY device it looked up in
> msm_dsi->phy_dev before it checks whether the PHY driver has bound, and
> dsi_destroy() drops that reference. dsi_init() calls dsi_destroy() when
> dsi_get_phy() fails.
> 
> Commit c04c3148ca12 ("drm/msm/dsi: Fix missing put_device() call in
> dsi_get_phy") then added a put_device() for the case where the PHY
> device exists but has no driver data yet. In that case the reference is
> now dropped twice, once in dsi_get_phy() and again in dsi_destroy(), so
> each probe deferral for this reason takes one reference too many from
> the PHY platform device. Enough deferrals underflow its refcount and
> free it while it is still registered.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: Fix double put of the PHY device on probe deferral
      https://gitlab.freedesktop.org/lumag/msm/-/commit/0aa12ba88813

Best regards,
-- 
With best wishes
Dmitry


