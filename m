Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FE0606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WVcosM3X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FUwAE6ib
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15CBD10E2B9;
	Thu,  3 Dec 2026 05:41:56 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D418F10E2B9
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:41:44 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3365XK2190937
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 05:41:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zYMALDmQc7vybVXHv4j2+F1dEfKQsYRaeXvwpexY3hQ=; b=WVcosM3XtqhUNF23
 3XbxRpEMWTWgdP7vVvEgVUolDi3w0hfSHdBqNuOaom1t6UESepwKuctLMwfvzvXh
 3zNwiALaMAGay0aZJPDHgLk5e47pjIvEeHsBFqDSI6btjBZ9NOgG19exeLRSA6C9
 FF1nsVHWEwq5HilOnyFz/e/g60XyVCakk9aZ3Zp0D2ks8xSw1Nf2wmwOgwWSBlF9
 Lb7as9R4+V/MRZnJWq7m0UIIMC/9XkVBhomNm37J0JwlTvRN9M0OFK0S5viSGu5E
 /BxIreUI3NoakAaxzVavDnrdc8Ms7tcQ8U4GmfdegcKl0W0e9l8nq9TQTGwAxy+j
 WwDsxw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbf55-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 05:41:43 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b427e5a37dso11975326a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 21:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796276502; x=1796881302;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zYMALDmQc7vybVXHv4j2+F1dEfKQsYRaeXvwpexY3hQ=;
 b=FUwAE6ibbJH8mimOwyuZAo2r8CNyPB0Y59NLBehXmEEsGB10uFrSRUDDgdgJ57YYIv
 yRS3ZhIpxlvqKFcx6Q2ea5iFpmnb0Vda2yjkMX/AzUjnMv9IPj8LcTdRDYvdxA9GPCX8
 /1gSJLpE4W+CB3ro0KEpMX+mH4UKT19kE7wDpQ2yyBPpb6pU1qJZCjbgd9DylK0OFAOx
 xZBDytgsaZe3LF4eaek1Wfg32i87VUl+U95HhYWGi/1SiAyKgkIWlyRtw9upXcYcdV9U
 Sh1j37fXyy2JKP8WzGdIHS+imUArYn+t5NsgynV1Gitv0za7mOJ/WhTJD7cvBNnM0rRq
 beEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796276502; x=1796881302;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zYMALDmQc7vybVXHv4j2+F1dEfKQsYRaeXvwpexY3hQ=;
 b=FuNJeG497UbZoZNtrIo6sVRuGPlTUaJjN55KLwhz1wvh88c8RvwMfEGS+uIzeY4adx
 bWqFDUrH+NWfbPuQHuSkv13ltdkufLbXXdCu0IxX0xLTkqzpZ56TjC4IFbgtrlIo9PK5
 jUju0TZzmFdI9PIKVl4U8uKrW4+gFdoui2sf2JFj4KcUT8gl6TaI8+6haiFIYy+sQ3IS
 1gdMXu+7buX+VdVnyD3GW1TB03hlvIpEYCfYFaerfsTg4tvDdvsP0trHyBxCy+v2Vh8l
 eOE3vhcwh/U1el4JeaX1aMV8R8M6nRO3h95xnBLkXkfViLz+H01KcETTdctEYs9wtsVW
 xhAw==
X-Forwarded-Encrypted: i=1;
 AL+hErEKU/UIl7s04dlJujmJmtrs0CFgfC+fSKuYgmDqoo3IOtcmdwh8DqwZiVmDjDE2k8jsHGonNlEOfoY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/K1h2okab9e9mT0+zGpl4eZBMx56Mmb+p/iWXVCEutXLPDpgQ6
 cvXfx4CPuKI4cVQfqMe7LPzKJO5p0oHmyOAC0sUauSUeCv4QH0piIKT5betLaO1u9x+bdXK9Q1f
 XSKgQeO3FzRrP3mqdr+sx4apFTnwgHFGlnMlV2uV+dMVB8WrlT9A1eBY0B0iUzbPEOQMCDU+Xgl
 0Qj2o=
X-Gm-Gg: AZFdTZdaYEgIbRLU7oq3ra8ZZYgKUDvm85nc0+VHV+DMt9dqBsdZN324rzyEdARoKRh
 OL7E2777li3qgIJQMeqntE6iS6rXzLzR0oICrUfcoYevxuwTFkWe34d+sWUcEI6TNZIfTC+PHQV
 kUxPgGgQzRfWi408yAa0VU580FGc01+BI5YvNOcj6w1XRBwjkdDAUmBbYqgSO3D9t4HzCdzxBHK
 KfmdD+y1Yi0Tn6akmYQwVUQuuuYOJkI207RHodBmF+GL31ILESo9EsHfX1CiTs7YTt9cwE4Rmbn
 xl36ZgEx62SsT5qPjccrJb/eh1mYNEPsZpefKcNiHx8NEiArwqZZX3wRBnaWXQ6HtNPP9n+4Cqi
 pi5/3TyVizTyoKY1gLxrpXeEewYDfLTWfSeGUdMDLocjAFjqslVqJAEeKZeSBajRIZ1JNpeguUk
 16vPelWw==
X-Received: by 2002:a17:90b:2416:b0:3b4:c66c:ba01 with SMTP id
 98e67ed59e1d1-3b4c66ce8f8mr22540809a91.50.1796276502471; 
 Wed, 02 Dec 2026 21:41:42 -0800 (PST)
X-Received: by 2002:a17:90b:2416:b0:3b4:c66c:ba01 with SMTP id
 98e67ed59e1d1-3b4c66ce8f8mr22540791a91.50.1796276501931; 
 Wed, 02 Dec 2026 21:41:41 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:41:41 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 11:11:30 +0530
Subject: [PATCH 2/2] misc: fastrpc: use fastrpc_cb_devices_destroy() in
 probe error path
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-2-b5e56e5c895f@oss.qualcomm.com>
References: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
In-Reply-To: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=1264;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=TUeAU4feEY0HwRw9HbKt1WN9A0hDudJ0vGNfUuajXJQ=;
 b=uyvZb57o44Gb6mGP/wyHGwUck2VJ7U6LRwcQ2FMEHnlAJxkPPDGnOlCc1GeXhb7+9dqw99fUY
 DZDYjDUIT9WBV4fXcfpT4dA0RtxJKEwhDeYEag5HEoHuNYw2vk8Z5jd
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX3Q+mSDdXXHCL
 u1U2WCt+ca0i668agH9DKEZelJ7z9VODl/xBIma9MX23Gk0b9YcfSr0sr423puDX+/rZggjh5VY
 4tV+a1FhSCwRXJPT7Yns16HMWEOAe9M=
X-Proofpoint-GUID: VQuapYd1r84irqDYAEXQbvWh0FgqUMZ7
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b110117 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Q6Xc_6a07FCLXD9nkCYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: VQuapYd1r84irqDYAEXQbvWh0FgqUMZ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX9LLUwgk6Qnji
 I9217q/Wi9A5Z8z5nAf+pqweQTZkegZZWhH2eho0Ce6a8k7Z/bDSBrPHZW8eYpRFkKwAxNPFAZn
 jaAiMBqSIdLnkDAdjZ2d8cG5pPLZ0Qo3aCcXcat7UIVdyrMkhd+mSEug0P5Jv6Cn0EqrbNyURx4
 sBANWW+/TYYpAIYYc3S+/dVgj9cOvtWUqrGRqXmXGBINrM1exJV1ejs/Ib9oEgcX/KNsM+CIwv+
 WmNhh18xhCSKcoytfB4PjoBPJtO07RORhWgD5CPu6i3uO5EX6htE0DDLxizTknzLWhM3UTiyyhG
 4Rw98y+qRZQGkF5v/+hT8PEQbARcWbEXexkuNjIvvZcQODPJPPMUkJKepozinBurf8q2cPRp4od
 uzmRBo9kBfkEy7YXqHkeHxS81IXC5ouYo/Dc+GnV6Z/IVFoxZ3g3oTrxcCW4dWf8j/+ieO+lAZ0
 ZJFIBAjUWx3m9zgUuoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030022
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 81b3908cf7b9 ("misc: fastrpc: iterate CB nodes manually
instead of of_platform_populate"), the CB devices are created by
fastrpc_cb_devices_create(), but the probe error path still tears them
down with of_platform_depopulate().

Use fastrpc_cb_devices_destroy(), as fastrpc_rpmsg_remove() already
does, so that the sessions are invalidated under the channel lock
before the CB devices are removed.

Fixes: 81b3908cf7b9 ("misc: fastrpc: iterate CB nodes manually instead of of_platform_populate")
Co-developed-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cb0972722e08..ff8a94cc522d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2854,7 +2854,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&data->lock, flags);
 
-	of_platform_depopulate(rdev);
+	fastrpc_cb_devices_destroy(rpdev);
 	fastrpc_channel_ctx_put(data);
 	return err;
 

-- 
2.34.1

