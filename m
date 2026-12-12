Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1374606A33E
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkpVPlvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V0BsKqN/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06FC810F12E;
	Sat, 12 Dec 2026 23:18:10 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC1F410F115
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:46 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaoCQ446157
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=; b=OkpVPlvGA1f0zkRV
 REDJzhYdkmbvoPQmlB9/8z/ESrTo0cl3OUYkw6l+f21NPoz/IHShPAzkkrs+yLV4
 q3rIo9hqEdRUhuNC7Q05CTLADymdP5zxaKGK78X83XeaKrOAjE9UcZ7rbQQjf0Ak
 yshw+ML1dU9Ylc51wZaMxf0CHEpAFoyBDC58UslzoxU9PEiUAwXTLh9Ck7bGHpkd
 eAOHYlfxlTZq1iiAtcuR18ZiHBQ+/CzBC8QYSWcbG5UtNmqJ18CcH95gzJ1hPE1l
 1db3maV+y5obhTGJTKCcKk6e3IBgBQ0Y9subgWgKlxR5XP7hH2UbRbLQix+iaJmB
 M+Dzqw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1m8d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:46 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d3e7ba879so39747691cf.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117465; x=1797722265;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
 b=V0BsKqN/qN6PEPX7xDiFm4KYRHB4iOLQbFiM3rMT5XiEUTiAkR97JLdqWTks2y1Czv
 f754rzkXx7kuV3nQxHaGzCN9rTz2N8d1JvcZyyDFDpeTEPK0R8SZz6XAcF8HDXOKLnxE
 S55cvJebNa7sQhXpsiSGgL1rpPi/Ow1lQ4AyAHT5CiEzcerh2D7k0tubbPi65F/GgSoA
 et2CmsLlsuzZoIhqKotJkfs4foZMj/Lwj5V4oHHbBuMVAF12oOvtVROvjym8104r/5lt
 U0f5aR/JNhiFh3UZoAPi27S1+RAQUW1jQ9a6PL/LOzsa/pUZjEFOxszPu2hCN/KoudPO
 Ujqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117465; x=1797722265;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
 b=YwufyvbHwKOmkx1LVfZV+52OPM+qdK5rj1LWxlnn20pcmV+R8t8f0mw+Gpn9gcDyEX
 6lhSnArAism6ZbB4FZl2qp0WwBcH3lXEz1Cdm1W59eGR+QlaimJoZjIfg0y1XZrOoec2
 FDOdi+q6t56mgq97B/FYt9TJ3pm2yf2NArSZsodNCVb4qx7QDz8cqFg5qm62exGvEqGL
 OxZcuQjjzLmyAI7ZCP/tnFQRavja2xROrvJRtyZMiwSJRefuZNPYdxpLPifUJiQtIBF/
 yO5iEMTdIFvI4C3iZYdBeJzLWInBjjvALj8qoQqMqIFXgZOmxfSInXysH0aGWyF3d5X4
 TITw==
X-Forwarded-Encrypted: i=1;
 AL+hErE8OnNbauZXLMkykC0juPCL4ghoj5cB8tsaOaB6laPTF8IG8Dua20keQWH47ri98gNYzdJpR9aCpgY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8B4WkB4WMHbkhpqFnKJwDSeGeFasnTsmTJSCzr2u+PiLB8U5hL
 XDig8G7RybsbMyM+Gox3LMDs4V4Qk5JGt6BD5Lx8wsJY5jrQtxdiZNtyOKgZruPdIO+WqEm9yTX
 A/JN7wmRQl0IK0bTxiuHEzqH9yBPaDAUzzYj4XGn41LQukmkasEWtJBZ7rkEZ+Beqiwk63ls=
X-Gm-Gg: AZFdTZc2Gl13sycrRUs9JCyX71sGKR8NWrQM/aGHz0wda95o/oUrH7APH/cKdlfHcCi
 1VKI2XAttNeoAjkIOVFAqlr8fRxWdWLYhAYVodr487q36mRJZNSGVkR14hKX+Ds/oFTTQjstQ1S
 yBzf8cDoRg2x1ydxXspA3An5VMOgxulN+k5XDeiv6/Oprdh7upNONDUb80VQYjIGHxmmluenFDB
 REAUYcVk7xPGhotiGzgz9ENW114NRmotGupW1+Gt56OHtVacPu6qq0KrYPGBMtKXJOCF3U44Bb0
 zPvM2uKXOSjXLwQ1KnbV9GmWjwEa5aeo58Kp+TsP2rEEvICXT1uIYYzoQkFhrZE+fmh0VUE+iMz
 GIBCX+y8rwoK271XU6IEBZ4D4mjEelYGi9gYKUD1auRkOfCqzvRSuh42wfbDd1QEB5CVqVCMrV6
 JGymxOm4pq8Hv+Iejqxh9y71xMlHjtdwub6IAnIU1X+xxBFqj/rpYmAbgIc5i6tA==
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id
 d75a77b69052e-55ea9d9aac1mr42906581cf.36.1797117465446; 
 Sat, 12 Dec 2026 15:17:45 -0800 (PST)
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id
 d75a77b69052e-55ea9d9aac1mr42906211cf.36.1797117464886; 
 Sat, 12 Dec 2026 15:17:44 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Bryan O'Donoghue <bod@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Jordan Crouse <jordan@cosmicpenguin.net>, linux-media@vger.kernel.org,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Robert Mader <robert.mader@collabora.com>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 0/8] drm/msm, media: define the UBWC buffer layout
Date: Sun, 13 Dec 2026 01:17:28 +0200
Message-ID: <179711279295.3092400.3943311834762110019.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd61a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=VhSX9JCd_iNTrYLwdgYA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3GL+1+gMvHad
 TSPWRx7ADjJlqLf1Lc+DMtbaywkbFC0j4r2vf6UfLkkaHYUlH6m3/7uCRkroWVx+zMVX2knwCtt
 PnoTyu71hrB4ifAooap1F/b8l3Iq3DHqoopFndyGVHtmHPykUOyynYAWtX6mmoHwjjUlO0gMNk0
 /qHEfHEMxHx1nAu0crzPKqon6cUuhGy0KTb0PnzRKFAOof+4ZSQ2SGvqlwtFO4b895aycLj/yD5
 x3mE5kkorY4ZFSPBHIpCI/Yb0hpDuPxRzFIkKTZbFTF89KB2sEZpcO9ZqUXvyEBDcFJPvNO/A1l
 mxzah8qPBSTQLWMQw/v6sMY9c1RnuWjc1eUNYo/DvgElsN+d8wdjrMo6JKG7Kdt1AivBpn+w5Px
 VlhQq/U5fYaIHvVA9AAOdlRfCNRwZUV1Bk55w19uFMT+wmAGrvhYShgn7gp/bCJxQgZOAym9DQA
 i6UZoANRxBMHtDQ7iKg==
X-Proofpoint-GUID: BA-4_YpGjOJ9TA7FKOiIA1seqpNnAUXt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3dHEU/CF0FfC
 Y44zn0W1yoIPRsCDqhHfkZzcGBKVAMPGCR4ByoYc1irE31HSpzZpH5wPkQ5Piu43oKpDHFtK5gY
 iRbaen+TUpslDUYbEtWYi392GcSUOBE=
X-Proofpoint-ORIG-GUID: BA-4_YpGjOJ9TA7FKOiIA1seqpNnAUXt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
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

On Fri, 06 Nov 2026 15:44:06 +0200, Dmitry Baryshkov wrote:
> The layout of UBWC buffers (DRM_FORMAT_MOD_QCOM_COMPRESSED, V4L2 QC08C
> and QC10C) has never been written down. The V4L2 formats are documented
> as opaque with four or eight planes, the DRM modifier as "macrotiles".
> In practice the video decoders, the GPU and the display controller
> exchange these buffers, so each side has to reverse-engineer the layout
> from the other drivers. Nicolas Dufresne asked for a contract to know
> what the V4L2 plugins have to compute when passing decoded frames to
> DRM.
> 
> [...]

Applied to msm-next, thanks!

[1/8] drm/msm/dpu: fix the comment on the RGB UBWC plane count
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2dd9576944f2
[2/8] drm/msm: separate compressed P010 and P030 (TP10)
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8b306228301
[3/8] drm/msm: move the UBWC plane size calculation out of DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/73cd3af2422d
[4/8] drm/msm: check UBWC framebuffers against their layout
      https://gitlab.freedesktop.org/lumag/msm/-/commit/5bdd4ddf7565

Best regards,
-- 
With best wishes
Dmitry


