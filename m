Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D026606A337
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f8naPzHt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a6XMOy6O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C440610E7E1;
	Thu, 24 Dec 2026 05:57:44 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A2B910E779
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:33 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5ShxI742646
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=; b=f8naPzHt5idwRPmw
 U4ZBZNAATvKRYQvJHruDGHE4nEMS5RqtCRTpQ38bRn0QUDmrekGwDTZWczsuNfcK
 CpQbBeOHwpko6S57zbqBpHObjioQXRhbVPX4KUBbep1Ohow6NbAw/mMgunTN5AvN
 7BmyweFWav5tYd+pY12N86pYhVS6sLl7sE8IgBBLlVA5xWupxvRAg0jAPqVUgJQ1
 GQV+bdgAPaXfqtJbKaDvYUYydhZEkxuAlwPgV7Vg0G/8kl/yZP5qHuMvVcr3BLcD
 DFoKmtngCLnwJn5E8RsboBhf04v5j8yMLQQ2kHHSexbn/P6ryG6NLbk0yzEcTSXD
 Njk8Yw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjbp0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:32 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8f2299aeab4so1383976b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798091852; x=1798696652;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
 b=a6XMOy6Oo+jwuXl2flCw+C+EP60AgLbdpsWmnq82ezHrZMOy3DY8Md9/qoXO8GmB/v
 Xa9zVGjkq1RIctKe5Bu7zNvqkk19wfmz7g4Ur93OpUHU1Bt3YsTy/SM/8wVn8B3XjBt0
 YPYjUE61XHEFVs58xKD9CQ26bR0LpVU/xfvQbdedGdIr7HtL62Ixj4kZa4trF6YZhtOH
 8yFYVb1g0TawNu43FK0YMUivklLKhbEDdY1JD7EJJ1qIosRNsCo+982JxSYYa5fQ2BL0
 6GXW/SI7eEg64yHbEdV4ybmU0MBuKpUJssLl4dYjpdOI3pf+IfOPVcio9imN62MiZd5i
 er3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091852; x=1798696652;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VRWFQMmfOhAdXsj6YFM6m5s/YKM/cmFaiuqWjca59kY=;
 b=ZMk4EwkR0N1Qd5RVwggEOFPTP8ylra8N1HYNpcvvEJYMkcPPRUPaUWOlLy4pFQNjsD
 QesX8flDJG7DrPtAdP+vNVfXNohCOgkzZZr+8MzqCYaCAsY4MUKAVxA0kvrVOAf3sE/B
 oeLKEnXfG133RWVpy9Z06nDr4Ge82vEDPm4wVkt7tGFmaKPhCZPAk9+JFa41Kwf7wI2d
 uSb2Vy36H0QXmn3IPyaeu3CflD2tgcoJlTxJSXrGPokRJ0QStkPPul5gHMdshI+HC2sE
 qh7eV+bdRj6t8r09DnUOqwKi6TyHASh5k02zbpg4vDePHN21q762ak/IUJQCpqMo6ucf
 Y7dg==
X-Forwarded-Encrypted: i=1;
 AL+hErEQmz9jKomToYY3qKhlcL+u39dvMjHcdO9HgiB6BpbBCXEkYs7j4YwuT+cuOGp254hpW+k7Q/5PRtI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH9hNu2D0oUr6xYT9Trp9y1xnPz9AV24tK+JGkMpp7yCOTfSkd+
 Ajn2HwU7+e+PlMYHz9DlVHPmeA6BTieFeu+MhTsthh5HbqfX0WexoY/b8qc1TF+DzU1UZpucFwl
 5MMFBEgn0pVZgVnlzaYCgQm1711gOQ9OfZ23HCqtNil+3c6dKiHwupRGLzDItzOT8Uxdr3lU=
X-Gm-Gg: AZFdTZeGnJf/oNGTPuaudL06OyPjdv3QNoWwyB9BECs4OwEDzJl4iVb5sQTgSGTFrvO
 lusZrevBg8RYPJNIA+/IXJ6G5Opy5v+bWfPGpKpUrC1E0Z/WnbGpBMvD1N8aDiUOkQ70H0eqetz
 wUKFTqt5SH3y1gssB/bhomPIzR0nF4d3z/Mj/Fwaa5rgcrjJn4w+vB0n2qGBnsba4dBUEDhJ545
 5NORYs6iMXlfXd1WSnjhUKfT3QpenSOlyLzTgKBEDCjzZdxOfyMMnJZsUBFJkV6TAwK02XmXU1w
 A9H4/jJnMzKciCHNOd4H1gTOk1g1UvMGRMdlwSUP187LI49kpcOZ0H5iOxNjlS0tkZkYeuVyKK/
 DRqsenXJIwgWhXTl4RqkrVMMRRRun4vRAX/TBk4pZDJStmXnS5BQSAnpk2nXLBv9rEyDAex3HJv
 qHMbbqhRb5gzJzf12Amog=
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id
 d2e1a72fcca58-8f274dfbae4mr6193879b3a.47.1798091851736; 
 Wed, 23 Dec 2026 21:57:31 -0800 (PST)
X-Received: by 2002:a05:6a00:f8b:b0:8ef:1d06:75d2 with SMTP id
 d2e1a72fcca58-8f274dfbae4mr6193843b3a.47.1798091851227; 
 Wed, 23 Dec 2026 21:57:31 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:57:30 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:01 +0530
Subject: [PATCH v4 01/25] virtio: Add vendor-specific device ID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1122;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=GarfczuQMc+vTCQFOwF20nMoLmGibGyTdxH8fgzaj4Y=;
 b=mjuTU8sOv7RxsoIPJv8wpKpTuPIOWobERPQEeiyXFB1hZL+Kjx3s1jMSaCH64qzBd2N15Y5dO
 X7QihErcitCDO0RToAs+lm2qHRD28YKx1DtOnOhgNE0YvI2Ng/Y+dfk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: YDHURr-VbUIIyL0Ex0FyVePXn5w8yBvr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX+bCFm7Zh4xeT
 YRZsL0zhq4Z6DSABr4lHMIbE348TTdHoOLFi/V4V+XRUHKuIYvUW+ZY5hUicUQH2nwe0Dhs3J1Z
 5jK95mlAArtmZRB0bBdjgAec9jnGx7ywy0V6DTDVfMcc/e8bR72NpRCtiYgQufbdXR94j4xW0Vj
 EzNZZsxXS7kfeBEJwFWGIQtRk8r2+v1PA27MkVThzuQ5fmK5k2fcjusqlvfxUbcw9LNGjR0zaeF
 Qlywd9bzjkFUyJruyPMtKLNeOuQOwvOI8ygyKPEzTrh/Yf/VJCTmNIcYDVFgSIDpJ1Ic2R7t6AA
 poioyvjzcHTasGbbLxZhoLOkHfuOlO4JKsNZ7Q0+/xTUmQLhrwRstd9HFV4DAgydWxO+WLMTGKb
 sLOwIYUmWpAhhe9y0MA30l0Nhi8DI/X2n5rAMU4Nbjkt/l3LbyYlmHlTrSSRarcstdfbVp0uDwh
 4l9KlFjcro4+Ev36aOg==
X-Proofpoint-ORIG-GUID: YDHURr-VbUIIyL0Ex0FyVePXn5w8yBvr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX4arkyLx1z3ZV
 duoX4KgqirmSKJaBl2Y1qdWQtlCD/3k43Uuh6mj2P0VOnpoPJ3eQwQSDEz0JEB9py7/uzaFxWzw
 FaVuoIvJIUvOABwSPvD+fAmB/hf0cjw=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cb44c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Gva-buRrl8eeyeTSwpAA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
vendor-specific VirtIO devices. This allows vendor-specific functions to
share one VirtIO device ID and be distinguished using their vendor ID and
platform description.

The value is proposed for VirtIO TC allocation and must not be merged
until the ID is formally allocated. The DCP function driver should match
the generic device ID together with Qualcomm vendor identification and
the DT-described transport.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..9a8b6a6a03a4 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
 
 /*
  * Virtio Transitional IDs

-- 
2.43.0

