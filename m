Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88504606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qt74joYH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KPgh5zbY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE160113523;
	Fri, 18 Dec 2026 09:58:31 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BC26113516
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:16 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q5au3189074
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MbYwy/N35IkeKahYPA4nWMIgwHXFyoMmw6MZQrl82c0=; b=Qt74joYHuHao2obB
 mAD9iHaJLFcA/EO24dI62wB1OLrKW7Q18AjggpufZygGL83PxMXEx7mzu3dYmLPV
 DRNmS1HurICNdgNmPtKDhzpyvGx5NTWeD8ZQmgPdeLRVSDT/498rlDUTRe8Zof+n
 93VcnHfWsyeK9ax/PJ8notFc7ZgxVghii5P5mrCdPsUHK2dgEReFzuIWx8qcX97J
 6eWMUYq/sLy6Ngmu048qc22ZEsW0QFaCQ+nqYdQ1j8q8o5B7bTQAtc/rr5DhPIZi
 SVvdzxUs8yuZ2TWPbxfcZ7C5C1B6w2RhpEH8lF+iYfUB22Kh/X9WvtI1RyW2+4Ja
 EnLEWg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mpt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94e82c0d587so317397085a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797587895; x=1798192695;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MbYwy/N35IkeKahYPA4nWMIgwHXFyoMmw6MZQrl82c0=;
 b=KPgh5zbYFsvUWyStjuzl3gLfjBbgtKA2f3hvq0/y2/GHmvuwJHjMfAg/vc3mJGJzrC
 mvrVgwuiCyDS1n+MsV2IZnDidDqu9669IYVbBY58o1RposYlJUDIHjcwGsNYH6C2PHrz
 UtapEAc3/ZD4VkMhVQ2EorB8S+GuJg98Vfxk7rpCAbVZ4/Cl7fVLDkdy1B0cEVEdDrwa
 XmnSmV9BIhSW5VrddmgzzZ50UtXg0drCbqEZ6nB+ec5/E+smyQ4M674kCMLl7HzJEfie
 bhDh4yTqlxaIkzOMvbLdXfqWMX4+lL0SZ829rAFnEl9EG5stRbjLGi+zvhVoPy6GIHCx
 r2+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587895; x=1798192695;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MbYwy/N35IkeKahYPA4nWMIgwHXFyoMmw6MZQrl82c0=;
 b=jTyzNDHnYN1H89dF6Hptu7UZgLxqRqogvryY1yB5bbfjWe4Io6e6+GfDJq9fAWCQw6
 SEcXojk2ArU4h0MEpsDTECuatRYDUvBycXGv5kQ9mRxwvW68HRtsdDuHQ59L2WCk0gvP
 woDTz5yBRYjuOLg2IbQLshUB8kmsewxC61VkyRuZHKo0TBAnCdBsqykW4ca50eXb9PpO
 TcVKZYRTZlAsdIGgLo2mfaogNI86wYsgojIO2bKwDzLpGECX/ddBrz3Y3WAq3otVhFOR
 MWXfrwHxwEy1A3dw4ZnAhajb+GZkpn0PVOOxFeSHOdzfJkxnDE0f7Bu9WaQAaFfXQH8h
 Zk4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHbwkSzVpcwF2rwmSBkof+5AdHMAxvbb57/6CruGw6Yejr6AXxaSvmCkPk6Myco+83cRK/VSouKEos=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHQ1Ed8XShQUWaGXP279rMmpCMLkgwSXqzQz1VuNdoTWdl3/bFf
 Jjrrid9EusAzIvgMhrX17iOqaz/yZJFL5z8DZ0jgxhtmSz9u0PIMnFioXi3xSujAPN3rMOL4Dce
 eoDf05T1F7PBkRvP5PLuHjm/sN9Inuzxb1GXpMD/0Kkmi3Fkbh1s4fC7+nPmKuIrB6ukK+jc=
X-Gm-Gg: AZFdTZeOsR9Ds9cs8burMqLczxOpePO1kCB5ibLQ+hUS2rJwmMAa15vIxyBSW4hFmcx
 5En7hNkMa5J0QVaJJFXlR9mxxpSLYfzWswYjYxmNfr0FhOuzDNTcykH4zyD8uV8JF4ntL++NJM2
 7+JvXylvgArXwPv3DFWzwaNl+5KMxCIVrU18CmNwrWz/53NdJ9eEdukGJSLjDnQj3MwqgzTze+/
 /bwX+8GmIvsIwdmmkBhmmrl8tyNVIjC1BSl7gzXG9u0T30/9/RyCxHUYVYpSCv8y0yXTy6ZRX7p
 w8Iji79cThtY2G/1H+oGM2GTNALwClV55/y5lL/ta4643dN9vltvhYF+LAYg85DczKZqfHbnRgb
 /hyxgS3hqqnP4z2I30dq+U3uLlNQUN8l0xk8JdB+6fcxX+HmOGl6XOn1/J9UUFO3uv5jfXpofhA
 eLO0Yd5PIoVjJ8
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id
 af79cd13be357-94f11622913mr842493785a.19.1797587894932; 
 Fri, 18 Dec 2026 01:58:14 -0800 (PST)
X-Received: by 2002:a05:620a:444d:b0:94a:d021:420e with SMTP id
 af79cd13be357-94f11622913mr842490785a.19.1797587894455; 
 Fri, 18 Dec 2026 01:58:14 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecab643c23sm7349222f8f.12.2026.12.18.01.58.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:58:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:08 +0100
Subject: [PATCH v3 1/2] misc: fastrpc: don't dereference the user from
 dma-buf callbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-fastrpc-uaf-v3-1-9715b602b5fd@oss.qualcomm.com>
References: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
In-Reply-To: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3594;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=drpwpcPKYZhLGgo+JblQnswDi9FJotHt4Sla7EzfJHY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQOyDbnAnrSHo1xky0F2HPtqbx/D/sU+8RvOD
 U/se1xf6saJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUDsgAKCRAFnS7L/zaE
 w/vKD/9MvahBfsNGWueUH+gy3i4ZSihbShbG2OEA/gb0w/m6phQuGdisd45BO3ZTEMC0ELD3bT7
 QPJNP8IIpMmzkLz6C3+gYEmQvC973zchmPEwYEApsEiPaqjnqyMPttqZMgN3yIZUtX58yZ2KpEy
 kLHlwrCvQqGN4MHr9n/D/x9OxYYjj5cu8aZV70XNM3trYFEWo50mv+6zlXiUTHG0yGsExDFqxzg
 rzIP/iCgRiM9wAiOWrtnsf8Igi7Ttg/m1egcv7f2C9wZO7k2TFPpvv0jo3UIwx0ODxuNkOueEMf
 9dzhCHEdTamXFU5Y/PJAoE/KckPfZ0wP53RHf0/4Ez6pbw8rV1Zs2vCQsQ7zgZuDJjkzqhTui7C
 uZRtneJaSreSpE3BhxqtYd1/Ish8rSEA82vko4+l9m0Xa09iItpbLyqZHxYrvrs3x4dAUltrmTa
 mX023aD1lDbZERaoHy8K8Go3t4Lr6s1pHAZoC69YcBOoYPKcFbAO5PbEqzs0yG1JIWUXglU/77V
 NhHjRn0MyyRFupRnQn7IdCEPbDDQwsiw3omBeMmj8hpp6s2zryFkGoarthYkCk1s21mTR0MG30Y
 Z/azyBnMNwmi1EzatgO8PrA08q1DlvO0SB3H/cW99LNoZGJa1mHLF0k2ZQwdEOTh26qgC4p9LXp
 X8U9sVcHEfORznQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1TszuNLwsZBH
 pMhYv9GvWl3kCU6qkPjBkLq+8ZWfgtcgxGvGNMRWCqNtpyHgj0VIYbBO0Hncq/MxOGZde6+ZeHK
 u6mcmaZVHnDYqLaFJwWMFcHSdEttYJE=
X-Proofpoint-GUID: UPIiUsfpY2Pr3aMNIviSg4QabKsbqnT1
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2503b7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=sVJV-TE3xhsmMhPTuKMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX5aGu3D+cnrUQ
 TvsSloOI6eOKnH8U8iVkgtzq+AnMoag/3x4au2EA00EF3b5V9Bz2d9RrcyJF01vYwI7y+4+D9tP
 nHXdZeLWHH9ru+kSCTOoeR+EeyPlNtHm0BpQJHrAE3ymkhBSSsDt8kvFJqBEFa+TTNrwgvmdSJT
 DgI2wD10J/Z6Zu7fIt7+ScXGJvRayw8XKJVlnT1XysWBtwZpw/q+psVqQqrKTD5UK1ifmunAi7m
 91UBaCu7WoDMxoq5hQVx+xVz/KhpVlvROqh7CFZyRX+LyzKLrv4rKqvQGmN9pI+aVk+vCv+HssU
 lPyKZ3gloh8XT/Q2auYb7ot7ni++7c9TV/dHIhP1FvNDjUJbSo3XhOnrUgjDViwDKwYNCM2YChR
 z6g5OjsGR4LWG843iVOhwBvw8ovqqlr02PgdZy5PVN5FMNSj7GERStTe/JfqeqLvoYyPfa3hB9R
 QY1eIkrLHP8VqpsRZ3Q==
X-Proofpoint-ORIG-GUID: UPIiUsfpY2Pr3aMNIviSg4QabKsbqnT1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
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
 drivers/misc/fastrpc.c | 25 ++++++++-----------------
 1 file changed, 8 insertions(+), 17 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa8e18f95c72db4ec6ef8933a23a1..8b3529ca7b023bb89069e065b7db45c273fae7cd 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -228,10 +228,11 @@ struct fastrpc_buf_overlap {
 };
 
 struct fastrpc_buf {
-	struct fastrpc_user *fl;
 	struct dma_buf *dmabuf;
 	struct device *dev;
 	void *virt;
+	/* Raw DMA API handle, without the SID offset */
+	dma_addr_t dma_handle;
 	dma_addr_t dma_addr;
 	u64 size;
 	/* Lock for dma buf attachments */
@@ -375,14 +376,6 @@ struct fastrpc_user {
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
@@ -486,8 +479,7 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	dma_free_coherent(buf->dev, buf->size, buf->virt, buf->dma_handle);
 	kfree(buf);
 }
 
@@ -504,14 +496,13 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	INIT_LIST_HEAD(&buf->node);
 	mutex_init(&buf->lock);
 
-	buf->fl = fl;
 	buf->virt = NULL;
 	buf->dma_addr = 0;
 	buf->size = size;
 	buf->dev = dev;
 	buf->raddr = 0;
 
-	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
+	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_handle,
 				       GFP_KERNEL);
 	if (!buf->virt) {
 		mutex_destroy(&buf->lock);
@@ -519,6 +510,8 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 		return -ENOMEM;
 	}
 
+	buf->dma_addr = buf->dma_handle;
+
 	*obuf = buf;
 
 	return 0;
@@ -890,8 +883,7 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 		return -ENOMEM;
 
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
-			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
-			      buffer->size);
+			      buffer->dma_handle, buffer->size);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -939,8 +931,7 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	return dma_mmap_coherent(buf->dev, vma, buf->virt, buf->dma_handle, size);
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {

-- 
2.47.3

