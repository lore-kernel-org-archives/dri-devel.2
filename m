Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935B0606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfo63H9q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7T/Gbvk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8FF71132DF;
	Thu, 17 Dec 2026 18:00:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2A841132F4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:13 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHHMJCs1264319
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=xf9l09kqHmH
 GtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=; b=hfo63H9q6WIqsYAnRVxuN0KpSpY
 fuCMQsfmV6wfY23+yA/0hSxSJ2Sjb666OiUJOYEn2uIxScZcGZPSswPZK0GReoLK
 9UpxHl/gPJFAWYX4s8uOGyKtEmarDF3F7pmuFM0Stf+q8qvl06BRXoWhUPCmR/pQ
 ZId9krWalDTRHaXDf9cThVAXpI0yFfY4OibCjLhNWRzT98Hu4gts+3UKPMb14RpJ
 ibHOJVbbnJ8ofqx970TgoT5BAX/gFznphMyZKYnOxURJsLr8EgpycIbWco+GOa/S
 wV9H1bJeIMFZ8uglwwxWCcoNBHPcCdXcYH7lIWJRQFFBMVEH1uuwVBkMWsw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3104qr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-ce3ca4adf02so635421a12.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530412; x=1798135212;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
 b=h7T/GbvkhwC6HmPQK8NpEaHaTpRFfWqMGlrhAYYaXRHsjEagNPGfxio2o7J3gwjX2O
 9epF0JBsdVFUsL6XolWy7Bpf7NaycTGjJrTpu2ofnRImvtY4kmX3WIuMCqb1wPRyObjj
 4YflBBW8jz9WrtO+qlmUyLO148oYfK7tQtcFuau2Kl1eZ2yzFMAi21BueWCqsXv4erxp
 Lj1scrvrZ6W00PiIbBtUSBqRnnU+Fiqt3Cm6QgPm4MDRcf+BDeqnpgpPcEiwTMF+rodb
 +tK/rtKLRny5zkUeTBsk5tnJ2/5tadPxxWMtcP1MKhYLJIcI7O1NsICugf5fqrGAgrk4
 aYRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530412; x=1798135212;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
 b=X4rni9lP3eujCRMRCm6ZQ7VMteXTURDHRMBjqRBcLqiXy+p3jWeu1iECJgsq+7Ftdq
 pcxbL6qmzeFLKJVkZPsvs8MRo8JXZmfDwWGIS1+FLvruLlr0FcTqZWlHzRbFU6aOTAT3
 MhYgrYrGH386e90/wLJmuNNgHv1w/NKvDfE6+exmSpo1WHt7zBeXGi6yz7+qwppZvJhR
 bL9+9oNTkQ/DZoPCbeoXJBsgpCPk27ByrJftxR1FTRzi6RPDrnI+amN0kbpqIRsW2bIC
 U/N01t3igQsAkx87394//X7txQ7EhYSjppLz42GF1DI8kNv1DrL9umuBeQe6KDdibmKz
 +qvQ==
X-Gm-Message-State: AB4q+uGB2PNUgKiAFKZc72cYrQshNrQ1BG6cr3neQElls3pqyTZKCY5F
 Sisz/FtSZWdXLIl1F6YRLNZSadneyT2Gub1d6DnXirXzDLnYK7XKJGcwkATKIvJN6gwHqkjO358
 ydQzdFaEyMPWQ8v951Fts1JAXGlAwSa2FWaNFzfDYUmnoecl9k+A77eDcmJnPjiJ5Z2qCYV9OOk
 bpdk8=
X-Gm-Gg: AZFdTZfzZdlcA7mnxBCRA+D9FBUKYpzmjVV9MnQI6J6XemnmLtI2RZc0Baj9DXvBtei
 wzcK+tOaGeyiWo5dsobojsyuuwzv6RJTJNwBzDDc+4KQ7hq+qzCyZubes5ky3FBpK+ajs4qz68j
 Iw/SHdZfGUfyw99mxnboHRV0ce8ulA17WWhqdHelNBhOhHRtBiS2Z9U9wzGa+g1r+SV0nuYZAA4
 NRjQrSc5QGzU8eEhyXwDENWTKxV2LrJmD95D1fMmvhdtiTFfkPfSNOPQDjc4Qf9XFLY72ydO7yr
 2FSH5kwwOPhKuXNZpVFEB2YrpToAdQKHUctMuxPviAwNX6oBCe5pEVxV7FlHjCND0b/BMxc1Abs
 HVE6ZMIWaXDscfFAks9XfA8KAAJ32r5t75XFHrb2xZtpfNSIGpAAZ+OLHIz8ceZItXR3zSb6ghe
 bEoqHLuiOAai/UbWO7OB9sWktDQYn0zwT4OL4aCQ6Ti4r1el/HB7vLUfGBXEDd3IomUZIBpYY=
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id
 adf61e73a8af0-429eb19b168mr2725138637.78.1797530411578; 
 Thu, 17 Dec 2026 10:00:11 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id
 adf61e73a8af0-429eb19b168mr2725088637.78.1797530410985; 
 Thu, 17 Dec 2026 10:00:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce403c9413csm317482a12.8.2026.12.17.10.00.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:10 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v6 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 17 Dec 2026 09:59:53 -0800
Message-ID: <20261217175957.31567-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX6hU4RQ9399pE
 7QMYKwho5L7/bKCYCmUbqEjhMWIyyvZ1PWzHWF2foiMYldWwbUbTiTtJODDoFEsK+VHF75mOYGP
 NIpFy2NcIXMWsuPLGeeV71w97f1Bit0=
X-Proofpoint-GUID: nkZg82KuBNVlf69xXXdNwdT4PMEUCOjq
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24232c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=0uYkMyxElRNnw2QMl1UA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX/W9FXyh2tjCb
 W1gK+pu9eHbQYauFoRqYnXozhCg9bvUNQI18BMHHBOK6hI00O53YidA/0cSQSvZen01q7Rdoduc
 Fh4EyNQ/wWdcPKax0g3o7QJ87eoUhp5zFzcyYbJomCKesQnENTPF8UfsrX8E37LqcZ2RcVGO1uz
 gJXnx6KZSp4pKb6YGZoePA7xb2XkvSbrJZOs1Y2SGJdW3AgBdwFMv4qMdhmGjgblUta55xVp1e5
 XR9bdWBwFiGzjY5SUfXSkNNCygpZq36lo15pNhvHU4WB/HqRjF/kMAs+g6S7nqR6dxdm76WfQs8
 vo+ef52M4vmwF5LD9pfl6o5/eS8X0GdmptebO2Tzv4xduf1LD0JFLSd7o1lOnIcc2RG5ZXnoJqd
 er0abXPbIgrLYqtoHPHAgiTO2ys9giEHQSEfEmDP93jwoX0pygXvIhx9KchVi5fHkL7R8QUuu29
 +RkP7yyLXIoFkYn+WJg==
X-Proofpoint-ORIG-GUID: nkZg82KuBNVlf69xXXdNwdT4PMEUCOjq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071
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

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.

(The diff is smaller if you ignore whitespace, because of the extra
level of indentation scoped_guard() introduces.)

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 85 +++++++++++++++----------------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 260ab3accc54..fdb846247eff 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,68 +293,53 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
 	int ret;
 
-	dma_buf = dma_buf_get(prime_fd);
+	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
-
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
-	}
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
-	}
+		/* never seen this one, need to import */
+		mutex_lock(&dev->object_name_lock);
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
+		struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+		if (dev->driver->gem_prime_import)
+			obj = dev->driver->gem_prime_import(dev, dma_buf);
+		else
+			obj = drm_gem_prime_import(dev, dma_buf);
+		if (IS_ERR(obj)) {
+			mutex_unlock(&dev->object_name_lock);
+			return PTR_ERR(obj);
+		}
 
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
+		if (obj->dma_buf) {
+			WARN_ON(obj->dma_buf != dma_buf);
+		} else {
+			obj->dma_buf = dma_buf;
+			get_dma_buf(dma_buf);
+		}
 
-	dma_buf_put(dma_buf);
+		/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+		ret = drm_gem_handle_create_tail(file_priv, obj, handle);
+		if (ret)
+			return ret;
 
-	return 0;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
+	}
 
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
+	}
 
-out_unlock:
-	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

