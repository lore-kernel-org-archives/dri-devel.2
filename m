Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B57606A687
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TycW4M21;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czJ5Nyqz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C38410E97C;
	Mon, 28 Dec 2026 05:38:36 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15A5810E97C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:25 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pIqu3817560
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QTKIgQunyvN0kfBFiRhIZHYvok93fGfmFMhw+0UoP/w=; b=TycW4M21/x4Bm4qz
 r4AVX6y75krMzPZsCrKMZ2rRJEjZ0zWkQKSTCU4GD450/UfPBt3QzAWfwLpGa+pb
 QIBJscRgyKYwvPo2H+b1yFcSm6W5f8i0p0l7HobyIKwey3fnjJHIseObPiEFoBaa
 3Dnau7iG7/p8txD8vPEKzMBRQO3HayFnGyhX9K3JVzyRCDyQkgTrFvImsJ5sPM6x
 dnmc4JD5VUF94zvyAvGWFJGxBFqdO981iW09vK0lbDUK/lFMuOm7eHDtMX+aR9qG
 e17fS7Jf8nMtOuCkCeZcqGwATt3YRJgqkCt4r6DSsv+wLwpPJTwvblqlJj6ye2J6
 LNox6Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym1sk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:23 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b9c4f48b8aso6407821a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436303; x=1799041103;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QTKIgQunyvN0kfBFiRhIZHYvok93fGfmFMhw+0UoP/w=;
 b=czJ5NyqzHh+EG5WpA80yc0aq9COprRlZWZXWpqnK4leC2k3zc/U54kzIg5IrwmNyg+
 HL128i3cd4koM8h4rO7OOWyxubKWDttoyAyDml9u5iKGsy2aAnPOPy43v5th+VjhoC4N
 eR/og886HUIlsLnTK0URbhZWFHDltJCSe59HkQY3vV9PuJpwqRuFKU/5MGwjySfFvIs+
 oUWZ3bO3vJPSPtWEV8B8Yf+sw6gU+sLOLrXcVEsE++60+PDWf5tYqJjotIRcgWOGtIUY
 Ick+2xcucG5VjV9rgw2QfodiBVpYC+iO40VTeqbiPevGUjAY+4l4NxDrWyvzIHQqkBaY
 uhHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436303; x=1799041103;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QTKIgQunyvN0kfBFiRhIZHYvok93fGfmFMhw+0UoP/w=;
 b=JFvBYDsZAtXwptv3eABEdS0ak53Y1U+8JP9r0gfhbKIZwjdarMewq2rK/ka3cLqD0w
 N3aWZKrIUQG3NsrMyScbezaPgFFC/L8qLfFw1WdLIC8tg6d9I5dDj3Nxi22cWXj2zEK3
 GM8vixX40t2u82seRAP9fJClF3NUkZU6COMW+fN8JsSNKI5YTOSc0+LXQTQQRIT1M6b6
 Wv5TogoO0Ef4DEauNFi7fBQk8CKRzR+/7Hw6rO6cPdt0dm5iQfFKErGJEwSA3PXmegCy
 e+KUTuBlOjSmpQ0uGK5c6uwYVUG4FFscz1InQ4whaO6PNUrRiRqc+NxKeyVrAOQ90xKs
 124Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEhx/XvO+F4B7rHim0FU+q0dkWKn0lLPhCLuIxcKDH9DX6DiYmNwz8b0Ve7l3MbiHYhFnDe9Y7RYBA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEiBjNaJ61NOnKkG/HKeClqBLLJsY3HpEkkWmaVhVwFfJCjIl57
 mhVzzfBTR7k+mbZ/5v8noUt4jcTA+2gCsAQQDSgQ/n6DYxqRHvMCKLfXDy6loazi42APkXvvmM2
 5EyRMWXDaemuaIlckSjwoq/wVi4verAP+G9mq1H1wKK6Q2Nobd1r++0K7wQU3VJmBQmOB7Y0=
X-Gm-Gg: AZFdTZfNEhJc6fUp7cbI6EytUOP8BUSsN8MO4mU6uCj1TGpPve5xvQQpW5hax7PFk0N
 MPeyGOVQ+k0gyIR5Q2xJLDDjVvOy63W0diCplIX5q3auvU56H3NoXGQs3GBh+Fb/pnGHRiDHm/u
 iGKf6D+aKrhRex0dhgp9h2/OqcZ0YKJWRxNmXx79/pH8ZaoMsMXfUDX+bYEms69OJz/I3LpbraR
 1aod3BPv0HZZM2K0Fvd4SU7cBnxuvRmGC7BYsULFmkjp+1yDmXA9QLoJgjD2UdSpv2uJ7YuD/g2
 bWrPG/AvihLV+LP2DoPkCinxzpNF4Io+CzlZ0vmWx89SJ/YbfR5bHvx4wYll64ADVEGrG8MpI5g
 k6C1521eGctf/uRikOfl8Yo2ymub8S6ynuVts4oOKQM7b53WPKMTjcGworZO1xGaV7x/eu4GraK
 /TIbhdcIl3XSJHwTk=
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id
 98e67ed59e1d1-3bbbbbd6d7cmr14479952a91.67.1798436302480; 
 Sun, 27 Dec 2026 21:38:22 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id
 98e67ed59e1d1-3bbbbbd6d7cmr14479917a91.67.1798436301808; 
 Sun, 27 Dec 2026 21:38:21 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:38:21 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:48 +0530
Subject: [PATCH v5 17/26] accel/qda: Add remote memory mapping to the DSP
 address space
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-17-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
In-Reply-To: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
To: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 krzk@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
 andersson@kernel.org, rob.clark@oss.qualcomm.com,
 lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
 sandheep@qti.qualcomm.com, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Daniel Pereira <danielmaraboo@gmail.com>,
 Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=25578;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=DFDN89sEI8z7zUOt2V1EeTd9Qp+tqLo1uNMnhB2mJv4=;
 b=2cSXO8ZJ4YCvUT1TXmIuJZpQvZykKYzCJnllZeI1h/5xA6/vxR8ZKzMVmkco3QR/wytiyADf0
 AfgL/UeL80CDUNQPd8+uYMHVmC2uA4LaedZuy5O0R9rZ4NyccbUgjg3
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX8pyBP1V8fPtO
 proLe33yI/JoZ+t5iGbaL08/EW+3VSZTIYf/cetXwVOyL7NkAIguT5Nub1cMvlJS0uiTXq2o1Zn
 B1A3lZ59lUPwpyYj4EN4rlHTsxa/SyU=
X-Proofpoint-ORIG-GUID: uHgNSEr8Nd1S0sfso-Sy4grP6i5WNw3W
X-Proofpoint-GUID: uHgNSEr8Nd1S0sfso-Sy4grP6i5WNw3W
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b31f5d0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=s72--giTTQaOIhx8OcEA:9 a=Co9Y5cDsxTsnzRCE:21
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX3r72H4jEzNuP
 XJIZJFrQhxYrSHpB3mxDptqklP4N81/kdBtsB2cdb3pw4pXPUxnnblWR67n6X4FYM120YDkJSL5
 +vbCAIA5+FjQllr2YpTY6KmqEvdJ68zteTaT6mtzCPe1Psg86gyBIVqVtcfer6AfC2I+MiV9CAT
 X4VNmwb1nVvV3CTj1QAMgOxVZiG3Kk9KyjtOqD09lLwvcXaP0N2EClOT+KhMdk9agCw4GecMeUj
 6iqhXoQQXtHMuDSaio2yLA5soV0qQArhLoVtgnB2qb6T50uRuDLSPD3dNrGM2Pp5GP5OAyqSVDw
 y4VSYOXK9fTOwmLcU9TQ7mAZQ3CagxPTn6+eq0aQEwcVpBV+W3gltPxeohef9KYK3mAkuy2OgIf
 CwhUcxno4jZi3euPEjyndwFf0CYnnN/z3hDMOQsTSeoeBFI/4oIFI/jzuMScWaDzjqs2NE6Dzh4
 ln0yhwr10A98vi69wwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280021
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

The DSP can only touch memory it has been told about, so user space
needs a way to make a buffer visible to it ahead of time rather than
only per call.

Add an ioctl that maps a buffer, named by handle, into the DSP's address
space of the calling session and returns the address the DSP will use.
There are two flavours, selected by the request: a plain mapping of the
whole buffer, optionally at an address the caller suggests, and a
mapping of a region of it with caller-chosen attributes and a buffer
identifier the DSP tracks.

The length of the mapping is checked against the size of the buffer, so
a mapping cannot be described as larger than what backs it. Buffers are
looked up in the calling session's own handle table.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     | 102 +++++++++++++++++++++
 drivers/accel/qda/qda_drv.h     |  34 +++++++
 drivers/accel/qda/qda_fastrpc.c | 198 +++++++++++++++++++++++++++++++++++++++-
 drivers/accel/qda/qda_fastrpc.h |  53 +++++++++++
 drivers/accel/qda/qda_ioctl.c   |  40 ++++++++
 drivers/accel/qda/qda_ioctl.h   |   1 +
 include/uapi/drm/qda_accel.h    |  46 ++++++++++
 7 files changed, 473 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index c747774fdc5c..f6be74323206 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -41,6 +41,8 @@ struct qda_session *qda_session_alloc(struct qda_dev *qdev)
 	session->remote_session_id = atomic_inc_return(&qdev->session_id_seq);
 	INIT_LIST_HEAD(&session->msg_buf_pool);
 	mutex_init(&session->msg_buf_pool_lock);
+	/* ALLOC1 so handle 0 is never issued and names no mapping */
+	xa_init_flags(&session->mappings, XA_FLAGS_ALLOC1);
 	kref_init(&session->ref);
 
 	return session;
@@ -72,6 +74,7 @@ static void qda_session_release(struct kref *ref)
 	struct qda_session *session = container_of(ref, struct qda_session, ref);
 
 	qda_session_msg_buf_pool_destroy(session);
+	qda_session_mappings_destroy(session);
 
 	if (session->init_mem_gem_obj)
 		drm_gem_object_put(&session->init_mem_gem_obj->base);
@@ -103,6 +106,104 @@ void qda_session_put(struct qda_session *session)
 }
 EXPORT_SYMBOL_FOR_MODULES(qda_session_put, "qda_fastrpc_shim");
 
+/**
+ * qda_session_mapping_add() - Record a mapping the DSP has made
+ * @session: Session the mapping belongs to
+ * @obj: Buffer that was mapped
+ * @request: QDA_REQUEST_* the mapping was made with
+ * @dsp_handle: Identifier the DSP tracks the buffer by, for MEM_MAP
+ * @vaddr: Address the DSP reported it mapped the buffer at
+ * @size: Length the DSP was told to map
+ * @handle: Returned handle naming the mapping
+ *
+ * Takes a reference on @obj, so the buffer outlives the GEM handle it was
+ * named by and the DSP cannot be left using memory that has been freed. The
+ * reference is dropped by qda_session_mapping_free().
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_mapping_add(struct qda_session *session, struct drm_gem_object *obj,
+			    u32 request, s32 dsp_handle, u64 vaddr, u64 size, u32 *handle)
+{
+	struct qda_mapping *mapping;
+	u32 id;
+	int ret;
+
+	mapping = kzalloc_obj(*mapping);
+	if (!mapping)
+		return -ENOMEM;
+
+	mapping->request = request;
+	mapping->dsp_handle = dsp_handle;
+	mapping->vaddr = vaddr;
+	mapping->size = size;
+
+	ret = xa_alloc(&session->mappings, &id, mapping, xa_limit_32b, GFP_KERNEL);
+	if (ret) {
+		kfree(mapping);
+		return ret;
+	}
+
+	drm_gem_object_get(obj);
+	mapping->obj = obj;
+	*handle = id;
+
+	return 0;
+}
+
+/**
+ * qda_session_mapping_take() - Remove a mapping from the session and return it
+ * @session: Session the mapping belongs to
+ * @handle: Handle the map ioctl returned
+ *
+ * The mapping leaves the table before the DSP is asked to unmap it, so a
+ * second unmap of the same handle finds nothing rather than racing the first.
+ * The caller owns the returned mapping and either frees it with
+ * qda_session_mapping_free() once the DSP has dropped it, or puts it back if
+ * the DSP refused.
+ *
+ * Return: The mapping, or NULL if @handle names none
+ */
+struct qda_mapping *qda_session_mapping_take(struct qda_session *session, u32 handle)
+{
+	return xa_erase(&session->mappings, handle);
+}
+
+/**
+ * qda_session_mapping_free() - Release a mapping and the buffer it held
+ * @mapping: Mapping previously removed with qda_session_mapping_take()
+ *
+ * Only call this once the DSP is known not to be using the mapping any more,
+ * since it drops the reference that keeps the buffer alive.
+ */
+void qda_session_mapping_free(struct qda_mapping *mapping)
+{
+	drm_gem_object_put(mapping->obj);
+	kfree(mapping);
+}
+
+/**
+ * qda_session_mappings_destroy() - Release every mapping a session still has
+ * @session: Session being torn down
+ *
+ * Runs with the session's last reference gone, so nothing can add a mapping
+ * while the table is emptied. Only the buffer references are released here:
+ * releasing the session's process has already made the DSP drop every
+ * mapping it held for it.
+ */
+void qda_session_mappings_destroy(struct qda_session *session)
+{
+	struct qda_mapping *mapping;
+	unsigned long id;
+
+	xa_for_each(&session->mappings, id, mapping) {
+		xa_erase(&session->mappings, id);
+		qda_session_mapping_free(mapping);
+	}
+
+	xa_destroy(&session->mappings);
+}
+
 static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 {
 	struct qda_session *session = file->driver_priv;
@@ -130,6 +231,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_GEM_MMAP_OFFSET, qda_ioctl_gem_mmap_offset, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_INVOKE, qda_ioctl_invoke, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_CREATE, qda_ioctl_init_create, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MMAP, qda_ioctl_mmap, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index ba9d9f59e282..9bf8affc3081 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -53,6 +53,27 @@ enum qda_domain {
 	QDA_DOMAIN_GDSP,
 };
 
+/**
+ * struct qda_mapping - One buffer mapped into a DSP's address space
+ *
+ * A mapping is an object with its own lifetime rather than something looked
+ * up by the address and length it was made with. It holds a reference on the
+ * buffer it maps, so the DSP cannot be left using memory that has been
+ * freed, however the GEM handle it was named by is disposed of.
+ */
+struct qda_mapping {
+	/** @obj: The mapped buffer, referenced for as long as the mapping lives */
+	struct drm_gem_object *obj;
+	/** @vaddr: Address the DSP mapped it at, as the DSP reported */
+	u64 vaddr;
+	/** @size: Length of the mapping in bytes, as the DSP was told */
+	u64 size;
+	/** @dsp_handle: Identifier the DSP tracks the buffer by, for MEM_MAP */
+	s32 dsp_handle;
+	/** @request: QDA_REQUEST_* the mapping was made with, which the unmap must match */
+	u32 request;
+};
+
 /**
  * struct qda_session - One user of a DSP
  *
@@ -95,6 +116,12 @@ struct qda_session {
 	int msg_buf_pool_count;
 	/** @msg_buf_pool_lock: Protects @msg_buf_pool and @msg_buf_pool_count */
 	struct mutex msg_buf_pool_lock;
+	/**
+	 * @mappings: Buffers this session has mapped into the DSP, keyed by
+	 * the handle the map ioctl returned. ID 0 is never handed out, so a
+	 * zeroed handle names nothing.
+	 */
+	struct xarray mappings;
 	/** @ref: Dropped by the owner of the session and by every invocation */
 	struct kref ref;
 };
@@ -181,4 +208,11 @@ void qda_session_put(struct qda_session *session);
 /* DSP process management */
 int qda_release_dsp_process(struct qda_session *session);
 
+/* DSP address space mappings */
+int qda_session_mapping_add(struct qda_session *session, struct drm_gem_object *obj,
+			    u32 request, s32 dsp_handle, u64 vaddr, u64 size, u32 *handle);
+struct qda_mapping *qda_session_mapping_take(struct qda_session *session, u32 handle);
+void qda_session_mapping_free(struct qda_mapping *mapping);
+void qda_session_mappings_destroy(struct qda_session *session);
+
 #endif /* __QDA_DRV_H__ */
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 390a40dd33f3..a7fd7acf14c7 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -259,6 +259,9 @@ void qda_fastrpc_context_free(struct kref *ref)
 	if (ctx->init_mem_gem_obj)
 		drm_gem_object_put(&ctx->init_mem_gem_obj->base);
 
+	if (ctx->map_obj)
+		drm_gem_object_put(ctx->map_obj);
+
 	if (ctx->session)
 		qda_session_put(ctx->session);
 
@@ -414,7 +417,10 @@ static struct qda_gem_obj *alloc_kernel_gem(struct qda_fastrpc_invoke_ctx *ctx,
 	return to_qda_gem_obj(gem_obj);
 }
 
-/* The context releases whatever has been allocated here if a later step fails */
+/*
+ * The context releases whatever has been allocated here if a later step
+ * fails, which needs @nscalars to cover every slot that may hold a reference.
+ */
 static int alloc_kernel_args(struct qda_fastrpc_invoke_ctx *ctx, u32 nargs)
 {
 	ctx->args = kzalloc_objs(*ctx->args, nargs);
@@ -425,6 +431,8 @@ static int alloc_kernel_args(struct qda_fastrpc_invoke_ctx *ctx, u32 nargs)
 	if (!ctx->gem_objs)
 		return -ENOMEM;
 
+	ctx->nscalars = nargs;
+
 	return 0;
 }
 
@@ -776,6 +784,41 @@ void qda_fastrpc_flush_pending(struct qda_dev *qdev)
 	} while (true);
 }
 
+/**
+ * qda_fastrpc_return_result() - Copy what a request returns into the ioctl data
+ * @ctx: Invocation that completed successfully
+ * @argp: Kernel-side ioctl argument buffer owned by the DRM core
+ *
+ * Buffer arguments are written by the DSP straight into memory the caller can
+ * see, so only the mapping requests have a value to surface, which the DSP
+ * wrote into the response slot the driver built for it.
+ *
+ * Only call this once the request has succeeded: the response slot is
+ * uninitialised otherwise, and @ctx->gem_objs may not have been populated at
+ * all if preparing the arguments failed.
+ */
+void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct drm_qda_mem_map *margs = argp;
+	struct qda_fastrpc_map_rsp_msg *rsp;
+	int idx;
+
+	switch (ctx->type) {
+	case QDA_FASTRPC_RMID_INIT_MMAP:
+		idx = 2;
+		break;
+	case QDA_FASTRPC_RMID_INIT_MEM_MAP:
+		idx = 3;
+		break;
+	default:
+		return;
+	}
+
+	rsp = (struct qda_fastrpc_map_rsp_msg *)
+	      ((u8 *)to_qda_gem_obj(ctx->gem_objs[idx])->virt + ctx->args[idx].offset);
+	margs->vaddrout = rsp->vaddrout;
+}
+
 /**
  * qda_fastrpc_invoke_common() - Shared tail of a FastRPC invocation
  * @qdev: Device to invoke on
@@ -1078,6 +1121,153 @@ static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *c
 	return err;
 }
 
+/*
+ * Find the buffer a mapping request names and describe it to the DSP. The
+ * buffer is held by the context until the request is done, so that closing its
+ * handle meanwhile cannot free memory the DSP is being told to map. The
+ * region must fit in the buffer, as the DSP would otherwise map past its end.
+ */
+static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct drm_qda_mem_map *margs,
+			    struct qda_phy_page *pages)
+{
+	struct qda_gem_obj *qda_gem_obj;
+	int err;
+
+	if (!margs->handle)
+		return -EINVAL;
+
+	err = get_gem_obj_from_handle(ctx, margs->handle, &ctx->map_obj);
+	if (err)
+		return err;
+
+	qda_gem_obj = to_qda_gem_obj(ctx->map_obj);
+	if (margs->size > qda_gem_obj->size)
+		return -EINVAL;
+
+	/* The DSP needs the stream ID folded in; see qda_gem_dsp_addr() */
+	pages->addr = qda_gem_dsp_addr(qda_gem_obj);
+	pages->size = margs->size ? margs->size : qda_gem_obj->size;
+
+	return 0;
+}
+
+/*
+ * INIT_MMAP packed layout:
+ *   [0] req	sizeof(qda_fastrpc_map_req_msg)		IN
+ *   [1] pages	sizeof(qda_phy_page)			IN
+ *   [2] rsp	sizeof(qda_fastrpc_map_rsp_msg)		OUT
+ */
+static int qda_fastrpc_prepare_args_map(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct drm_qda_mem_map *margs = argp;
+	struct qda_fastrpc_map_req_msg *req;
+	struct qda_gem_obj *kernel_gem;
+	u8 *gv;
+	int err;
+
+	const size_t off_req = 0;
+	const size_t off_pages = off_req + sizeof(*req);
+	const size_t off_rsp = off_pages + sizeof(struct qda_phy_page);
+	const size_t total_size = off_rsp + sizeof(struct qda_fastrpc_map_rsp_msg);
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_MMAP, 2, 1);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 3);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+	gv = kernel_gem->virt;
+
+	req = (struct qda_fastrpc_map_req_msg *)(gv + off_req);
+	req->remote_session_id = ctx->session->remote_session_id;
+	req->flags = margs->flags;
+	req->vaddr = margs->vaddrin;
+	req->num = sizeof(struct qda_phy_page);
+
+	err = setup_mmap_pages(ctx, margs, (struct qda_phy_page *)(gv + off_pages));
+	if (err)
+		goto out_put;
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, gv + off_req, sizeof(*req));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_pages, sizeof(struct qda_phy_page));
+	assign_kernel_gem_arg(ctx, 2, kernel_gem, gv + off_rsp,
+			      sizeof(struct qda_fastrpc_map_rsp_msg));
+
+out_put:
+	drm_gem_object_put(&kernel_gem->base);
+
+	return err;
+}
+
+/*
+ * INIT_MEM_MAP packed layout:
+ *   [0] req	sizeof(qda_fastrpc_mem_map_req_msg)	IN
+ *   [1] pages	sizeof(qda_phy_page)			IN
+ *   [2] empty	0 bytes, which the DSP requires		IN
+ *   [3] rsp	sizeof(qda_fastrpc_map_rsp_msg)		OUT
+ */
+static int qda_fastrpc_prepare_args_mem_map(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
+{
+	struct drm_qda_mem_map *margs = argp;
+	struct qda_fastrpc_mem_map_req_msg *req;
+	struct qda_gem_obj *kernel_gem;
+	u8 *gv;
+	int err;
+
+	const size_t off_req = 0;
+	const size_t off_pages = off_req + sizeof(*req);
+	const size_t off_rsp = off_pages + sizeof(struct qda_phy_page);
+	const size_t total_size = off_rsp + sizeof(struct qda_fastrpc_map_rsp_msg);
+
+	/*
+	 * @offset is 64-bit in the UAPI but the DSP takes it in a signed
+	 * 32-bit field, so reject anything that would not survive the
+	 * narrowing; setup_mmap_pages() checks it against the buffer's size.
+	 */
+	if (margs->offset > S32_MAX)
+		return -EINVAL;
+
+	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_MEM_MAP, 3, 1);
+	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
+
+	err = alloc_kernel_args(ctx, 4);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+	gv = kernel_gem->virt;
+
+	req = (struct qda_fastrpc_mem_map_req_msg *)(gv + off_req);
+	req->remote_session_id = ctx->session->remote_session_id;
+	req->handle = margs->dsp_handle;
+	req->offset = margs->offset;
+	req->flags = margs->flags;
+	req->vaddrin = margs->vaddrin;
+	req->num = sizeof(struct qda_phy_page);
+	req->data_len = 0;
+
+	err = setup_mmap_pages(ctx, margs, (struct qda_phy_page *)(gv + off_pages));
+	if (err)
+		goto out_put;
+
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, gv + off_req, sizeof(*req));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, gv + off_pages, sizeof(struct qda_phy_page));
+	assign_kernel_gem_arg(ctx, 2, kernel_gem, gv + off_pages, 0);
+	assign_kernel_gem_arg(ctx, 3, kernel_gem, gv + off_rsp,
+			      sizeof(struct qda_fastrpc_map_rsp_msg));
+
+out_put:
+	drm_gem_object_put(&kernel_gem->base);
+
+	return err;
+}
+
 /*
  * INVOKE_DYNAMIC: the argument descriptors are supplied by user space, which
  * is also responsible for having imported every buffer to a GEM handle.
@@ -1157,6 +1347,12 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 		ctx->pd = QDA_USER_PD;
 		err = qda_fastrpc_prepare_args_init_create(ctx, argp);
 		break;
+	case QDA_FASTRPC_RMID_INIT_MMAP:
+		err = qda_fastrpc_prepare_args_map(ctx, argp);
+		break;
+	case QDA_FASTRPC_RMID_INIT_MEM_MAP:
+		err = qda_fastrpc_prepare_args_mem_map(ctx, argp);
+		break;
 	case QDA_FASTRPC_RMID_INVOKE_DYNAMIC:
 		err = qda_fastrpc_prepare_args_invoke(ctx, argp);
 		break;
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index 0bfca2374a97..8ab955ba3718 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -45,8 +45,10 @@ struct qda_session;
 
 /* Methods of the initialisation handle */
 #define QDA_FASTRPC_RMID_INIT_RELEASE		1
+#define QDA_FASTRPC_RMID_INIT_MMAP		4
 #define QDA_FASTRPC_RMID_INIT_CREATE		6
 #define QDA_FASTRPC_RMID_INIT_CREATE_ATTR	7
+#define QDA_FASTRPC_RMID_INIT_MEM_MAP		10
 #define QDA_FASTRPC_RMID_INVOKE_DYNAMIC		0xFFFFFFFFU
 
 /*
@@ -160,6 +162,54 @@ struct qda_fastrpc_create_process_inbuf {
 	u32 siglen;
 };
 
+/**
+ * struct qda_fastrpc_map_req_msg - Request to map a whole buffer
+ *
+ * Layout the DSP firmware parses; do not reorder or widen. A wider UAPI field
+ * is narrowed at pack time instead.
+ */
+struct qda_fastrpc_map_req_msg {
+	/** @remote_session_id: Session the mapping belongs to */
+	s32 remote_session_id;
+	/** @flags: Mapping flags (cache attributes, permissions) */
+	u32 flags;
+	/** @vaddr: Address the DSP should map the buffer at, if it can */
+	u64 vaddr;
+	/** @num: Size of the physical page descriptor in bytes */
+	s32 num;
+};
+
+/**
+ * struct qda_fastrpc_mem_map_req_msg - Request to map a region with attributes
+ *
+ * Layout the DSP firmware parses; do not reorder or widen. A wider UAPI field
+ * is narrowed at pack time instead.
+ */
+struct qda_fastrpc_mem_map_req_msg {
+	/** @remote_session_id: Session the mapping belongs to */
+	s32 remote_session_id;
+	/** @handle: Identifier the DSP tracks the buffer by */
+	s32 handle;
+	/** @offset: Offset within the buffer */
+	s32 offset;
+	/** @flags: Mapping flags (cache attributes, permissions) */
+	u32 flags;
+	/** @vaddrin: Address the DSP should map the buffer at, if it can */
+	u64 vaddrin;
+	/** @num: Size of the physical page descriptor in bytes */
+	s32 num;
+	/** @data_len: Length of additional inline data */
+	s32 data_len;
+};
+
+/**
+ * struct qda_fastrpc_map_rsp_msg - The DSP's answer to a map request
+ */
+struct qda_fastrpc_map_rsp_msg {
+	/** @vaddrout: Address the DSP mapped the buffer at */
+	u64 vaddrout;
+};
+
 /**
  * struct qda_fastrpc_msg - FastRPC wire message for remote invocations
  *
@@ -243,6 +293,8 @@ struct qda_fastrpc_invoke_ctx {
 	struct qda_gem_obj *msg_gem_obj;
 	/** @init_mem_gem_obj: Memory the DSP loads a new process into */
 	struct qda_gem_obj *init_mem_gem_obj;
+	/** @map_obj: Buffer being mapped into the DSP, held until the request is done */
+	struct drm_gem_object *map_obj;
 	/** @pages: Array of physical page descriptors inside the payload */
 	struct qda_phy_page *pages;
 	/** @work: Completed once the DSP has answered */
@@ -320,6 +372,7 @@ void qda_session_msg_buf_pool_destroy(struct qda_session *session);
 int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 			     struct qda_session *session, void *argp);
 int qda_fastrpc_invoke_pack(struct qda_fastrpc_invoke_ctx *ctx, struct qda_msg *msg);
+void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp);
 int qda_fastrpc_invoke_common(struct qda_dev *qdev, struct qda_fastrpc_invoke_ctx *ctx);
 void qda_fastrpc_flush_pending(struct qda_dev *qdev);
 int qda_fastrpc_invoke_legacy(struct qda_dev *qdev, struct qda_session *session,
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index a6dfacb6e588..701456518e31 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -114,6 +114,8 @@ static int qda_fastrpc_invoke(u32 type, void *data, struct qda_session *session)
 		goto out_put;
 
 	err = qda_fastrpc_invoke_common(qdev, ctx);
+	if (!err)
+		qda_fastrpc_return_result(ctx, data);
 
 	/*
 	 * The init memory is the process heap: the DSP keeps using it for as
@@ -191,3 +193,41 @@ int qda_release_dsp_process(struct qda_session *session)
 {
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
 }
+
+/**
+ * qda_ioctl_mmap() - Map a buffer into the DSP's address space
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_mem_map)
+ * @file_priv: DRM file private data
+ *
+ * Fields a request type does not use must be zero, so that a field given a
+ * meaning later cannot already carry a value an older caller left in it.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct drm_qda_mem_map *map_req = data;
+
+	/* Output only; the unmap ioctl takes the handle this returns */
+	if (map_req->map_handle)
+		return -EINVAL;
+
+	switch (map_req->request) {
+	case QDA_REQUEST_MMAP:
+		/*
+		 * A plain mapping has no region attributes, offset or
+		 * DSP-side identifier, so a caller that set them asked for
+		 * something this request does not do.
+		 */
+		if (map_req->attrs || map_req->offset || map_req->dsp_handle)
+			return -EINVAL;
+
+		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MMAP, data, file_priv->driver_priv);
+	case QDA_REQUEST_MEM_MAP:
+		return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_MEM_MAP, data,
+					  file_priv->driver_priv);
+	default:
+		return -EINVAL;
+	}
+}
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index b2c7bd25b138..afb3ed0e132e 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -15,6 +15,7 @@ int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *fi
 int qda_ioctl_gem_mmap_offset(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 7152d3d62b46..6880a141c897 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -17,6 +17,7 @@ extern "C" {
 #define DRM_QDA_GEM_MMAP_OFFSET		0x02
 #define DRM_QDA_REMOTE_INVOKE		0x03
 #define DRM_QDA_REMOTE_SESSION_CREATE	0x04
+#define DRM_QDA_REMOTE_MMAP		0x05
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -29,6 +30,12 @@ extern "C" {
 #define DRM_IOCTL_QDA_REMOTE_SESSION_CREATE					\
 	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_SESSION_CREATE,		\
 		 struct drm_qda_init_create)
+#define DRM_IOCTL_QDA_REMOTE_MMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_MMAP, \
+					 struct drm_qda_mem_map)
+
+/* Request types for drm_qda_mem_map.request */
+#define QDA_REQUEST_MMAP	1	/* Map a whole buffer */
+#define QDA_REQUEST_MEM_MAP	2	/* Map a region of a buffer, with attributes */
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1
@@ -174,6 +181,45 @@ struct drm_qda_init_create {
 	__u64 file;
 };
 
+/**
+ * struct drm_qda_mem_map - Parameters for mapping a buffer into the DSP
+ * @request: QDA_REQUEST_MMAP or QDA_REQUEST_MEM_MAP
+ * @flags: Mapping flags for the DSP (cache attributes, permissions)
+ * @handle: Handle of the buffer to map
+ * @attrs: Mapping attributes (QDA_REQUEST_MEM_MAP)
+ * @dsp_handle: Identifier the DSP tracks the buffer by (QDA_REQUEST_MEM_MAP)
+ * @map_handle: Handle naming this mapping, for the unmap ioctl (output)
+ * @offset: Offset within the buffer (QDA_REQUEST_MEM_MAP)
+ * @vaddrin: Address the DSP should map the buffer at, if it can (input)
+ * @size: Length of the region to map in bytes, or 0 for the whole buffer
+ * @vaddrout: Address the DSP mapped the buffer at (output)
+ *
+ * Makes a buffer visible to the DSP of this file ahead of the calls that use
+ * it. QDA_REQUEST_MMAP maps a whole buffer and uses @handle, @flags,
+ * @vaddrin, @size and @vaddrout. QDA_REQUEST_MEM_MAP maps a region of it with
+ * caller-chosen attributes and uses every field.
+ *
+ * A mapping is an object in its own right, named by @map_handle, which is
+ * what DRM_IOCTL_QDA_REMOTE_MUNMAP takes: the driver already knows the
+ * address and length it mapped, so it does not have to trust a caller to
+ * describe them again. The mapping holds a reference on the buffer it maps,
+ * so the GEM handle may be closed while the mapping exists; the memory is
+ * released once the mapping is removed, at the latest when the file is
+ * closed.
+ */
+struct drm_qda_mem_map {
+	__u32 request;
+	__u32 flags;
+	__u32 handle;
+	__u32 attrs;
+	__s32 dsp_handle;
+	__u32 map_handle;
+	__u64 offset;
+	__u64 vaddrin;
+	__u64 size;
+	__u64 vaddrout;
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

