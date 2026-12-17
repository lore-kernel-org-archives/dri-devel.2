Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADAA606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Q9zqJM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kAJgD8Kh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD6141131AB;
	Thu, 17 Dec 2026 15:30:30 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08E64113198
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:06 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHFBETM898042
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=; b=K6Q9zqJM3DoSOO3J
 06UUGbvP7WBwEZFiIoILj2zyG392sutToRI/soCJAZ7US+lMB0wBMpjc69FABUXk
 bz9S7ZGU6o4Nwyz00lixcObEnfb9gOfIXrwIYfDu8MWjUsxUzhvRwohc86v636+e
 MMb7xblc+W5lm/nsmnq8lYhQlxLj8T3Vq08rgqCxjARHngVaz5qK63a8ZrRbjh/4
 gHSMJvTtk2gQrzWTGGlZvxoVs0AP0Gqer2sH8Zte8tmHlSxCBx+zw0P5MWc0Utup
 eH273SKfNGsqkh6AeppMgoTcL7W75m7XXJeOfvj3Qp09TmG5QQ2y5pMVy6XMFnqQ
 iGuKaw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmduns5fw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:05 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7cc10da5ad4so112911137.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797521404; x=1798126204;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
 b=kAJgD8Kh52mriTc4iWNKL1VNjGlBdfH19oJS/EiUFjnajaU81Nvfx0YhpPkzi0ynor
 0q/nhmrDb9sEMb4WZNekBqcJu+EJkmh316U7DfagJBYT9nwHSe3FOcZcZj8agisLn8xE
 yRYZvWlhCYNQzbp+7wRF0bvx6jmkiM/yyfpqWdENrce5/OpikE2BrKtKWFqR3WZJCzcY
 4TcWVUAS81ua7LZZobnZUq+rK6R8I2BvcwVx32lfYaVt/3Os/4yYHPQWLGricYIyVocX
 GVQy6WRi0/MhqeANpruqHlKVq5GI2sozTVC8iA9yTxzc+9brU9aYNpQvsSGhV6RIWT/Z
 T2Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521404; x=1798126204;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZiTYUR1q7iuet1BKsErfCgbLmmeTzNbjXzIejMv6SIE=;
 b=QvQh5FClhdpvQ9yefdpN3RqE8iLiPvuKn4nwLDAsLYsFIjHv6B7aRE7BU2VkRxR7rF
 1jsABqEShwo/wAcjD8IbYTDszH4Brl50lE3JMyoAGNQwOWxZHCVfz2B9GVAyQLvTB7OO
 xAn8gi3W8GUQbuQ+JQlzSNcDGOFzwEVUPbRhPYM3zKQzX5DYTZtvq4jNns6DOKnCV0lp
 VR74n3/J1X4SAKG6qrHlYgFq1L5wYDip+jkF9J1rgnDE6doJyx+mp2dlGeO2mqhLSrwo
 kavgYzM1O5RjzDHD8Fk0/iqWt9BY9BAZC/8cEesukwgBzuR6D9PNw8/vMstARnxMMHLZ
 s8Og==
X-Forwarded-Encrypted: i=1;
 AL+hErFwIU3baF1MoAyW08Toa5hSc4AsfR6/JlnDlqpCNBUfokF8R0KUU2iI42gEFyPovbXhqs90xWRoGRE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFbY7JgvQFaiRmZPRCNqZKkQ0lQKhUVlTBQvAoG213TqStbFAJh
 LcM1s+ZSzpoSyfAvw33R6TQOpJbE8TH8rn3XImZmmOUqC5b7UxhBPWpg6pQ4W9mymmFYbkao0p/
 voH0svmyKg+r4eQjz/JRfDk2r54k7St1hrlPVKwlygbkV56WuCqFT03d2Xv/Ndod2DQmN7SE=
X-Gm-Gg: AZFdTZcZDSxmkARO4emq9hi6N1G4mp8nNG7JEryp4+55J1vas/b2m/vF/j9PcUPFg4N
 BOIjDHGsID7xJiN4ozyPzoWbykeg0+tI+3qTB3E4MXwv6G97M3oo8bNIRDkMsbcSTmL3J+FdJOO
 ovYWwemPVtCGn0q9/iC6RAAY6P1skeaakvi9oMVHW5JFCVHi9FkOljz5gaXHk62kDJojjBfJTL7
 go1PG83i6vpwnhCwYjmo27JZ3c6xxdMuu1dEt7IMxTxGIQH4QpDXU+g0NiLQG+rj+QmM3NsYek/
 u25XSAuacJx4p7fyUs4k+OdLygMU1p1HaTe9nxu5euiyPq8gdjKT5qTnn/V5dDtKBOZkIPvJDH7
 XErV1bctRaanKey64sr9IWaFG8U3p5Owu7C90emRdzfwuMTVCy6a5pzEb7XTT9JdfCE85ncmrhV
 75X7bzyPIbK6mFMu00kb2bQeksAe/td+BWsF5h/iwecqoySEKka/hiuILpq673P88uIL6u/3oAb
 g==
X-Received: by 2002:a05:6102:3907:b0:7bd:732e:c615 with SMTP id
 ada2fe7eead31-7dd6c1ec00bmr995087137.26.1797521404135; 
 Thu, 17 Dec 2026 07:30:04 -0800 (PST)
X-Received: by 2002:a05:6102:3907:b0:7bd:732e:c615 with SMTP id
 ada2fe7eead31-7dd6c1ec00bmr995035137.26.1797521403570; 
 Thu, 17 Dec 2026 07:30:03 -0800 (PST)
Received: from brgl-qcom.local
 (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr.
 [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:30:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:29:57 +0100
Subject: [PATCH v2 1/2] misc: fastrpc: don't dereference the user from
 dma-buf callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-fastrpc-uaf-v2-1-e2a0130694cb@oss.qualcomm.com>
References: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
In-Reply-To: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3379;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=odwzoqn32yUqALZy+M43QyxnF3MgvWfUflpf3LPRk80=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3vzhj8ts5f9yGa4axUZtsDogq1OBIAciUb
 5uOFmwH8NOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 w7z3D/9+E7AYRknjjPLyhMVkvJ6Uv4Mp/2o50qFdmT6qcUmAIHl8ukkFNlwDkuMh8GEFSXoyu08
 d8amWs4Z1Me0RLZc5SThYvVnssXqg3qesI+1zzJQXX/XhRn6fJtO228BMCsZmYFOCOpu8ZjLt02
 oYOCEPhOhrxRaa9Ey0yeSJwzCaBgqjIlVxGh1PKtIDM8pTsLfqCnTPIHLwSdsYZ/1FaQWFOZl4U
 KUXywVobRezMYqGmo/wmbXo8p9uu5AEX+mc6cDzKfkxZ88J7fKSZjAfHfhxXsyO61rDgHyl6vpQ
 9MwNh2NWaXVDP/eT7ORKOmTBkgC99z1PVfEcyjgpdmQYaIGQVHH/SpBn18Vnb84PL8I+1Hbxzu6
 B3ydo9rtX5neN83vznqVwP4w732SRHr53MuJF6SpA98i/JBVVtquuSkJ/yw9JD0di+KqWXhDX76
 w4EJyF1wr1y2R/yIcMsV7/z0rDU6JVrQ1fiiy/ECTqyNvPphq9eM5Z4q1D5avmo1W1W9hWbEtxc
 LMRMIogPu4A/szIN2Y1O6Qqx4d7AM4QEFtKobpGT+QUo/KXEV/i4iqQHdx7fYXX1Et5kkctSXBb
 yfCf3V5CyN5N5bhL6/drvVIBKLqZBk9wsScOPqgj0I5TICEiozhd+8E5N1Xq42QJywXHwaOtqVf
 V0QrABKp7jnhUqw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX6CvfljKhVDUw
 2o4TqCXY7VQPwxxIps94hFDbhhU+HIqvOQk8duKzK8XJkiC+Fb3uQGh2jtb+AMVZGLgDnDA07Ta
 731xFVSGYlnCMm0qdAfVXzCnyMrYSZM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX1NCOrFZiCdEf
 YGD6jkcMcjr4QSO34jauwaoBV4EOzfK2qSJbEB2+gtuejEe43jrzaaYT0L+V6fO5zjV6EBZlfOV
 YA1WitB7/MSTj8Wkvgs1Qd2gTYGVlRT2i02mImoIQ7vzH3AV9U2zl7BoP/Kri5vcL+JQnOuMMLv
 nfIW5VS5LdFYr6wDLm/iDZ5subSdt85M1e8xnNXc22xc9Ck3hv1jRa8BCpKEMAc0RjWoUQsbIm/
 m5xHnWBktrWs2LTORZvMBVeW7PZZIctQdZ7Cfs3X7E9J/H09wcqzcPMadmfm22u4bsvMEcnc9HU
 Bf0yxtx9thN2lUNsbd5t4eb4tK/ASYX1PbsuOd8Ud1BT6HE18IN5gmbelfIl87eosUnh5Ddqt7s
 zAG96qdaq3FOrL7gmjnOBq0qbRBgSSeXCLnZaztzq9WHRE90r22d27Ihs2+nMgaJDdusRBfO46b
 3sgHRmaTfEscB+HO2oA==
X-Proofpoint-GUID: CLpsqgljhm3EcS808drMF4L_3bw_j8fX
X-Proofpoint-ORIG-GUID: CLpsqgljhm3EcS808drMF4L_3bw_j8fX
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23fffd cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=sVJV-TE3xhsmMhPTuKMA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Buffers exported with FASTRPC_IOCTL_ALLOC_DMA_BUFF dereference
buf->fl->cctx in attach(), mmap() and release() to strip the SID from
the DSP address, but the dma-buf can outlive the device file and with
it struct fastrpc_user. Releasing the dma-buf after the file is closed
then results in a use-after-free. On Seca this oopses in
fastrpc_release() when a CDSP is stopped with cdsprpcd running.

Keep the raw DMA API handle in struct fastrpc_buf and use it instead.

Cc: stable@vger.kernel.org
Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa8e18f95c72db4ec6ef8933a23a1..b93d441ff033a3102068490f46d9d08c0fe8a0f4 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -232,6 +232,8 @@ struct fastrpc_buf {
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* Raw DMA API handle, without the SID offset */
+	dma_addr_t dma_handle;
 	dma_addr_t dma_addr;
 	u64 size;
 	/* Lock for dma buf attachments */
@@ -375,14 +377,6 @@ struct fastrpc_user {
 	struct kref refcount;
 };
 
-/* Extract SMMU PA from consolidated IOVA */
-static inline dma_addr_t fastrpc_ipa_to_dma_addr(struct fastrpc_channel_ctx *cctx, dma_addr_t iova)
-{
-	if (!cctx->soc_data->sid_pos)
-		return 0;
-	return iova & GENMASK_ULL(cctx->soc_data->sid_pos - 1, 0);
-}
-
 /*
  * Prepare the consolidated iova to send to DSP by prepending the SID
  * to smmu PA at the appropriate position
@@ -486,8 +480,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -511,7 +504,7 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	buf->dev = dev;
 	buf->raddr = 0;
 
-	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
+	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_handle,
 				       GFP_KERNEL);
 	if (!buf->virt) {
 		mutex_destroy(&buf->lock);
@@ -519,6 +512,8 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_addr = buf->dma_handle;
+
 	*obuf = buf;
 
 	return 0;
@@ -890,8 +885,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -939,8 +933,7 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle, size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {

-- 
2.47.3

