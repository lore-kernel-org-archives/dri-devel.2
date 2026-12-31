Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA63606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kycTmtQZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kiw4gg4v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E95910E45B;
	Thu, 31 Dec 2026 04:57:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F01F10E1C1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:54 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26Y1q808837
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=; b=kycTmtQZ1KlOEz6l
 Eaq+w1lD6fMHdvH0VVsNrf2toCa4d7F4zL/LJH+1G27WtnxduQLS7z1nDEEZAV3E
 0g0pDMkb+CAcf74e1NGvs0I9Z7e6FjpSWbng4jgNIus3JrnUOGUpU8UQYmAHFTpd
 sLCvzJoGNczQdqkwSTixnlgdLpADflWO9UpvCufFNDuEQLCaretEsKUCuA4mYWl4
 yb1CVNwCwGq7Ke6eVYZjteQTIZ/q6TiWTpKF8ptqduwshve+h2kUqqaXtRYj/Qzg
 UPLKDHG2MhVeAnPwuXzu2O9nYTfKZtPWazSeM/hrWZFxVmTzpHxH3nSOuSU1t1qH
 4g1NCg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfggqr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bc3799ae1bso4101702a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693013; x=1799297813;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
 b=Kiw4gg4vNq3apuOxQn5mTlkMW62q0VwoHXV5Swvzwd+9q3DaT3LMe6TxHdufNLlfMq
 dZ/72jN2lR4KqZSVI2E7lJtr0StirVxg25DavbkrcwzGLyuSpnZFtV2YB8+b11M+MLCP
 frSX3Jo1ZtBmOSU8SG0cNGqHARMraXo+n0Qet6i39Iifcxn6gFClT3NfLhUVARV5FQxM
 jV7kgwPodZWuMXUGbpIl4v23hiRwEGlCtHYdfAoVS1jsFQfZE7sNdW/E9ox6rAyDCmkD
 +sO6iBtLtIZLliTN3iF75fmU55HNIzeP/9fsTV//PuVSyiZCIi3djcbyM4I54FpkXnE6
 +/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693013; x=1799297813;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Mtqe7v4oqpInSwuCp3iml9Gv1P872GfcvX7arxqTQc8=;
 b=xg5aBq6BsGBHzXRPpmJ1mpyQnxP9iTAja0SsoQHrkRSTq9ibLC8LJj7HcKeM0FuDe+
 TYiReOwM5OfBsH9jEk2EWfOWngBUYRxmg7D0zppv2ZFvWe2P9YTp/BWUuz2ypF/OIwKY
 JRJqv3FLkcxu5GDKcTnYNJMJtP787W3scgliQzPAQaTNnEptxCXiBgstyDYLK//Sx+M/
 rmm7gafn39jl8hhTqcSRIKSfnTxCDyyfdgIUh7C/XdroOZrpQUGneqqvJuJzeHpRFCoE
 RfDG7lMG9kPd44JQbZM1QzKqXs8zAXyXdpUnfVNugml4k4ko57Vlw6BptFQpTmfDak8Y
 E+kg==
X-Forwarded-Encrypted: i=1;
 AL+hErFYIu173hQosMwY90CSZ+J4U+2L1VQqjUGD5F1EfStOYnoh2y6xwZWUg7/otgxp5DgJDyJ+3vYOq8g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEsZA/YCDDSpKppSQkFfcbcy/8ScrljiDwJsdNDCXp7SUqa6nt5
 ZgoOyxL8qOizvq3f+AbCw6qg2cyFimOg0VtmXwiNmbPu9aBSQU4yCLD9Xj8+IZ+VMGpSMvw7Vjx
 otvCaA33hPjFcfJ5ZgLKQyTqpFc8BUVoNr7Qien65tO1VjV4812IMw5Vdc1Yhf4OT6t789xw=
X-Gm-Gg: AZFdTZeSBQCHYxNDakZybj/OrlKPaBkeTuZM36NHge9cSmP3cbV0fN9fwBZjtE71rv4
 3nzITZVJjeg7wyK4Pk6kyU0L5YiuZFXThIp2KNyk4iydXS90k8fiuUUsIN2KW8N9qWxwjkrTAcv
 tmHbYEi/jnZqREQxejGvxPEia7bdG7psk3HT8p5zdY9JqxzoAA0Ke2J6uz3FPZwGlzz2glXxUSD
 ntjN4Px1g1CSiaeOz+PfOGhIj0/gmB2uGrOobIsKFqlT4xIS78NYuc2MPVINgbnGvnz/2xv6o6O
 2EaLu7AbxhoB1gSxwhezMis5tYqhamMa+6OirLKEOIl2oNeXJFBuBmJ7EdE4hIIQunTWf6twQZL
 vfprnEJ9MeyvkZMScZMVE4ozdb06QtmaZsigRHBJynSRUUph3yvNeP5ilEBHQ6u5SRWAgCHtSf5
 ++td7XmAb6
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id
 98e67ed59e1d1-3bbbb49aeacmr20877447a91.47.1798693012781; 
 Wed, 30 Dec 2026 20:56:52 -0800 (PST)
X-Received: by 2002:a17:90b:2ccf:b0:3b9:2b58:e5d7 with SMTP id
 98e67ed59e1d1-3bbbb49aeacmr20877434a91.47.1798693012308; 
 Wed, 30 Dec 2026 20:56:52 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:56:52 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:24 +0530
Subject: [PATCH 02/10] drm/msm/adreno: Add a quirk to identify the
 secondary GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-2-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=942;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=IS2wcI5Hdu8j9tcxAP9lk8lfXnIQQVWvWdKPZPjylXA=;
 b=ZoNEjfm8fHhr62Tzbs5lQ+HzXuL/i2w/PUZWd64afn3LJggA0H0q5D5M5q4NHMxLWObzNdT4N
 Hi6wKR1iXT7A5XubxCo4Jad2OI3gBDBGKnkJ9l+wnjIkubxX0zvr9ZA
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: Lmh5WK_S-Tg_iNR-9gUaeEv8DzW_moID
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b35e095 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IIenXdp_Hmooo1PE:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=NjmM6LbgiZ1afzjyJp8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX9cEoRlWnnJB6
 zovPgfzPYWT2dzgMUa1aesuqsEylqE+86W/6KrPlYPxsV0Mizuany1JTFV0iobFcMmXwdV2OMxo
 +8fzHqZB7X1oW7pavlaMoWIJItBiKyA=
X-Proofpoint-ORIG-GUID: Lmh5WK_S-Tg_iNR-9gUaeEv8DzW_moID
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX2pvhwiBCC4eh
 K1MYbTvFF+XZ/sLbMlUaOQ1wuJODh6OvNgSF5pY0OreVpdruNZULuPpr2iefx4D5vAFayFXMG47
 xTzWLSiBoBrUfdVVYJcRrj2UdKBVgoN+K7tREEbPAZMxc4c0ltX7MeJEQhQxqs84eXQF1UvLVe2
 6DKpgVWRnlE8hvCOrUVywT3uF9vTT4KHIGkoeAquXRfKwngJQo0L4xN0GDNh7i4VPgri+V2GXD7
 m8dZAQJ0fS/Kfr+q0xRzcQojHK6e46YCacp/5QhUGhFmBGXBXjllxkBeZTs7fTNsRZ/aXQtlcOZ
 y4QZqOMhHNVz/P1CwdXIuGInQ3XWxX3dD5FQg7yTyNiLsJRDg2/YElqPpG7svTqqKlBTEPwl+fk
 nqvvmDpIWeOSbhAxlPqOtvtA3xo2iI9TAHpJpTBeeTvO34PdW+V/8NV0rjuHgftWrdETdZcU5W8
 kOdhcaUKmS6ZaWy4IOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

On a SoC with 2 GPUs, the secondary GPU can need different resources
than the first one. Add ADRENO_QUIRK_SECONDARY_GPU so that the catalog
can mark it and the driver can tell it apart.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 51fbce50e2a3..3f007eaff9cf 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -64,6 +64,7 @@ enum adreno_family {
 #define ADRENO_QUIRK_4GB_VA			BIT(6)
 #define ADRENO_QUIRK_IFPC			BIT(7)
 #define ADRENO_QUIRK_SOFTFUSE			BIT(8)
+#define ADRENO_QUIRK_SECONDARY_GPU		BIT(9)
 
 /* Helper for formating the chip_id in the way that userspace tools like
  * crashdec expect.

-- 
2.55.0

