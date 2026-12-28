Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB5D606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYmoXWgi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tv5Lvsxd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D261110E9AE;
	Mon, 28 Dec 2026 05:39:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5622010E9AE
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:27 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3p8JA3068965
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 56EMEYlOp6EsLKzIJ/lBS2g+55EfWR3gjI+FKsCytBI=; b=fYmoXWgi/QsH7TRI
 WG5wfgdem7RQ3MrepO5poyJ23tx8iK4k+0zZ54uR9DAr05c0sWO8UcdKqTnn4/Vc
 caulMseaYesaoBcrOgaUt+ulcWUTkowirLhL163N86dHM7EbAtOUXZn8uAXzBATu
 DOHV6TmQIB268rXTFfNztIcTTxL3L3E5JSjxyctsWm/8QLRhazest1jQkrjGVRgq
 zujUldhuPebUm5RgSBh474qMZGkqUngNEozi+5y11qVNlLBJL0UpCNEtVGa2xyLx
 rf+GmcJXwJWWsfBhzAtjptDccPwwHawT3aHStElCNAlJeU4RGmHPgWgx9h7fBgTd
 DufAAw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6c4m3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:39:26 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f77b3446ebso63636775ad.3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436365; x=1799041165;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=56EMEYlOp6EsLKzIJ/lBS2g+55EfWR3gjI+FKsCytBI=;
 b=Tv5Lvsxd2Jy8nBSE3Y/Ef9ygipMO2jvhc8N79w9f0oWIAqkgqlmUFVJe4IMkFph83P
 eIuYsQTgwOsymnHH2OzAoNLJqDMMMyCPhY4P6W7OSOEwp2H6i+PagcnR8R8kp5xOAi50
 ugfCSNGjGiP3xZwKT968OK746YZ5NnXilHZO6FvG/tdFdyRICSVeov6EIwiWiH2Lz4aA
 YT/AalauhMJnoMzlCYZ3mLM7+dvkmdGBcK5NvG1mr8C1yDGVh1Z9bnqSpcHZqSN2+Uk/
 FPytsuv6Tywz9R0vY37QdTdEg64egK523YKWSV5211ZFV7CRdLK8ZuHFa8fdnFvU1QYt
 PGFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436365; x=1799041165;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=56EMEYlOp6EsLKzIJ/lBS2g+55EfWR3gjI+FKsCytBI=;
 b=m5fyN+cn3wNyY3nFZG5axgr/E+x0uNJ7zP8f02Fqk7fJ7u6XtM+DyvmbEW1euLSKVM
 y4KtV2HK6qd/3/lFPvFjkFrfobHS56Tq9NFjlmb3jPiQL36k+fvptnH8zCJ9+etCsrBl
 uBeAr/EJHFUltlBfFyPzc98wnRJZU2F1ZgPRZTxp1kxNr2VpsfBczDs1DFIhj5ut633+
 yqhkmCSmxV5qbafB49Rux0jR2DNArUUBrIwn7nuypI+fauNuqdwjDvMqDOHqvvoNORcD
 dbPBwE75PuT025E9+wunhgXTY1HmiGzXt+9ATGKGuRQ9rMeIzjOnTKSMsftIx00SuTCT
 E27g==
X-Forwarded-Encrypted: i=1;
 AL+hErGtOjaUXHxY7Z/VMMrRX+oVKPLuEguUjl7HDsSbPqQY/TPUvRzmsKZe2Xf9e3qffp8J5E/7SwG8Jlc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHUUg/smZp11aPM51algTwDJ99hWzf41xkIkDs4lfcp6k6vuNn8
 /PpiBQhldKDrfQPh6sUuN2ifl8MA9vzgofadW7knj2FG39yIP+YfS3jrjqE5hNQ0muUTnfav5eX
 FtmffgaPYeE5yHLDnBQ3rMwgkg3gDxvA3N8voafMjj6sA4OcKjoL7o52A2am51QjpRy4Sz9c=
X-Gm-Gg: AZFdTZcCpl3qhYeET+IFBDvrFWnqD/ymv+h1hKxcwt7H2ive3oPGWKpqNDb5WTAvlli
 aUzLWL+sKTn7XAQOzw0tSV/8+5i3f6NrL7E1oF4blxraZ7RLFIOZdTfPoPiX0TWorlJptPDALAy
 Rg1p6rTt9JbjAbI/yuzzQJRwCPhn9HE0E/scjOKnf0NJioyCh5OVbOnT7lsusj//Z4Kg8AHQVHW
 DX6ugcl22ajimzvaZVJs65XLL0G26A+1blYQgph3zN2hvpCusQ21YWJ6LzCmKXb4qCeXb5HFAL+
 p4shd7Sm9q9di4yw0VVJSr1COT3BIgUky5Hes12qGXINr5UtdVvKhrC48tkj/9B2rpsugwGNz3f
 M3cHjP8P1W/ATcGx+zxljquvzhNTly/ex42q/r2F07V+xrOkGC6Ah3XN3yrF6t1h1QW5+FElUIH
 mVV5OOOFYDae1GepE=
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id
 98e67ed59e1d1-3bbbb438d7dmr14870290a91.20.1798436365033; 
 Sun, 27 Dec 2026 21:39:25 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id
 98e67ed59e1d1-3bbbb438d7dmr14870274a91.20.1798436364474; 
 Sun, 27 Dec 2026 21:39:24 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.39.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:39:24 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:54 +0530
Subject: [PATCH v5 23/26] accel/qda: Add DSP capability query
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-23-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=12498;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=bI8tzgn4+hYmH6C65uu602kcvUPzVc0WPVt7ysQ+h2M=;
 b=1+8hem6d6lDrkjqibz+gpDpRv90V3AWoDc73UO/SUm5TiJFX+Zc10OWzFW7kY9tPSLVF7AUF0
 zRo41K3OcZ1CckYyYzg7eZFzPDZHx/00jJXXI6unBVh6Wn5m8Qaja2o
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: 0LguV61DltQ4opJLS5gl8O3NMKjequ2V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX2fi/4IiZUHUY
 nkNODnTSkwq+ts7l5L4RU8hpU1xcQaBlYoYHNXhKZI63383pdudysUSKzWPio63urU02PtknpOS
 HCz/W5BbkRq61uO2dREsVAXW/GzMWUM=
X-Proofpoint-GUID: 0LguV61DltQ4opJLS5gl8O3NMKjequ2V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX59EeEl7SmxZF
 XsWxI05hRDsSumSaaDAG7X2Caq0iUGiBNIqmUdVDF6AEf4bzzKR7ITy5ZiFIbUG/6znGIUMz2ak
 Vjxzd/PBa98OcTIUmD4pCwdVOaCWUXMm53Gifp6Ns9wtYrfljMn9Z1nRMBHwL/qc71MGzJm/J1j
 h05Ljlf1TkSABp3317uRI6WOUe3ztSi9trsLiERfueeBp/Gd2BVvLES0MPNEj1sOXUn2QU4jvXV
 I00q3Vv1CyM8BO7O/CIxAsK55p/1dmM3+8n8FTIUpH1aNRxCrquu/2sSuX/GpW7t/HKUenb1XJE
 W52XpvngRcyO2jONsGpdc1hvW0/ASUl6G7obU9ic6JR1OBykrQZwcvlSmaO1pLCnuefAe9LjAlj
 awTVXf3sKO+EBMBmaP/LpEMJQYt5eh3MSbRxnzOrkGEZUU/vI4QvySMn4KqBFKXgT9TVw7dYHKk
 hD4cmbdOXyF4vKtPCcg==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b31f60e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=jCTkvYzvtLQ-SfVfoygA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280021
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

Add a DRM_IOCTL_QDA_QUERY query type that returns a DSP capability
attribute, such as async support, unsigned PD offload or VTCM size, so
user space can ask the DSP what it supports without a separate ioctl.

The attributes are fetched from the DSP through its stateless utilities
handle, which needs no process context, and cached on the device the
first time any session queries them. Later queries from any session are
served from the cache. Index 0 of the attribute array is reserved for a
value the DSP does not provide, so only the attributes above it are
exchanged with it. A DSP without capability support makes the query
fail with -EOPNOTSUPP.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c     |  2 ++
 drivers/accel/qda/qda_drv.h     |  9 +++++++
 drivers/accel/qda/qda_fastrpc.c | 52 ++++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h | 13 +++++++++
 drivers/accel/qda/qda_ioctl.c   | 59 ++++++++++++++++++++++++++++++++++++++---
 drivers/accel/qda/qda_ioctl.h   |  2 ++
 include/uapi/drm/qda_accel.h    | 12 +++++++++
 7 files changed, 145 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index 7d787db631b4..d06c4b615345 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -268,6 +268,7 @@ struct qda_dev *qda_alloc_device(struct device *dev)
 	INIT_LIST_HEAD(&qdev->cb_devs);
 	mutex_init(&qdev->import_lock);
 	mutex_init(&qdev->remote_heap_lock);
+	mutex_init(&qdev->attr_lock);
 	xa_init_flags(&qdev->ctx_xa, XA_FLAGS_ALLOC1);
 	qdev->ctx_next = 1;
 	atomic64_set(&qdev->ctx_seq, 0);
@@ -295,6 +296,7 @@ void qda_deinit_device(struct qda_dev *qdev)
 {
 	qda_memory_manager_exit(qdev->iommu_mgr);
 	xa_destroy(&qdev->ctx_xa);
+	mutex_destroy(&qdev->attr_lock);
 	mutex_destroy(&qdev->remote_heap_lock);
 	mutex_destroy(&qdev->import_lock);
 }
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index fa4cf242b607..6b2e394ca85b 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -35,6 +35,9 @@
 /* Upper bound on the "qcom,vmids" DT property */
 #define QDA_MAX_VMIDS	16
 
+/* Size of the cached DSP attribute array; index 0 is reserved */
+#define QDA_MAX_DSP_ATTRIBUTES	256
+
 /**
  * enum qda_domain - DSP domain an rpmsg channel reaches
  * @QDA_DOMAIN_ADSP: Audio DSP
@@ -188,6 +191,12 @@ struct qda_dev {
 	 * to, or NULL if it could not be created
 	 */
 	struct auxiliary_device *legacy_auxdev;
+	/** @attr_lock: Serialises the DSP capability query and protects the cache below */
+	struct mutex attr_lock;
+	/** @valid_attributes: True once @dsp_attributes has been queried from the DSP */
+	bool valid_attributes;
+	/** @dsp_attributes: Cached DSP capability attributes */
+	u32 dsp_attributes[QDA_MAX_DSP_ATTRIBUTES];
 	/** @vmperms: VMs the remote heap is shared with, from qcom,vmids */
 	struct qcom_scm_vmperm vmperms[QDA_MAX_VMIDS];
 	/** @vmcount: Number of valid entries in @vmperms */
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 9067456f8fd5..7f4eeda3984d 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -804,6 +804,13 @@ void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 	int idx;
 
 	switch (ctx->type) {
+	case QDA_FASTRPC_TYPE_GET_DSP_INFO:
+		/* @argp is the attribute array; entry 0 is reserved */
+		((u32 *)argp)[0] = 0;
+		memcpy((u32 *)argp + 1,
+		       (u8 *)to_qda_gem_obj(ctx->gem_objs[1])->virt + ctx->args[1].offset,
+		       ctx->args[1].length);
+		return;
 	case QDA_FASTRPC_RMID_INIT_MMAP:
 		idx = 2;
 		break;
@@ -1171,6 +1178,48 @@ static int qda_fastrpc_prepare_args_create_static(struct qda_fastrpc_invoke_ctx
 	return 0;
 }
 
+/*
+ * DSP capability query packed layout:
+ *   [0] count	sizeof(u32), the capacity of the array below	IN
+ *   [1] attrs	(QDA_MAX_DSP_ATTRIBUTES - 1) * sizeof(u32)	OUT
+ *
+ * Index 0 of the cached array is reserved, so only the rest is exchanged.
+ */
+static int qda_fastrpc_prepare_args_get_dsp_info(struct qda_fastrpc_invoke_ctx *ctx)
+{
+	const u32 attr_count = QDA_MAX_DSP_ATTRIBUTES - 1;
+	struct qda_gem_obj *kernel_gem;
+	int err;
+
+	const size_t off_attrs = sizeof(u32);
+	const size_t total_size = off_attrs + attr_count * sizeof(u32);
+
+	ctx->sc = QDA_FASTRPC_SCALARS(0, 1, 1);
+	ctx->handle = QDA_FASTRPC_DSP_UTILITIES_HANDLE;
+
+	err = alloc_kernel_args(ctx, 2);
+	if (err)
+		return err;
+
+	kernel_gem = alloc_kernel_gem(ctx, total_size);
+	if (IS_ERR(kernel_gem))
+		return PTR_ERR(kernel_gem);
+
+	*(u32 *)kernel_gem->virt = attr_count;
+
+	/*
+	 * The DSP writes the attributes into argument 1, which is why the
+	 * reply is read back from the payload rather than returned: the
+	 * cached array is filled by qda_fastrpc_return_result().
+	 */
+	assign_kernel_gem_arg(ctx, 0, kernel_gem, kernel_gem->virt, sizeof(u32));
+	assign_kernel_gem_arg(ctx, 1, kernel_gem, (u8 *)kernel_gem->virt + off_attrs,
+			      attr_count * sizeof(u32));
+	drm_gem_object_put(&kernel_gem->base);
+
+	return 0;
+}
+
 /*
  * Find the buffer a mapping request names and describe it to the DSP. The
  * buffer is held by the context until the request is done, so that closing its
@@ -1494,6 +1543,9 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 		ctx->pd = QDA_USER_PD;
 		err = qda_fastrpc_prepare_args_create_static(ctx, argp);
 		break;
+	case QDA_FASTRPC_TYPE_GET_DSP_INFO:
+		err = qda_fastrpc_prepare_args_get_dsp_info(ctx);
+		break;
 	case QDA_FASTRPC_RMID_INIT_MMAP:
 		err = qda_fastrpc_prepare_args_map(ctx, argp);
 		break;
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index e633eedde64e..1404f2a5a0fc 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -62,6 +62,19 @@ struct qda_session;
  */
 #define QDA_FASTRPC_INIT_HANDLE		1
 
+/*
+ * ctx->type tag for the DSP capability query. Not a wire method ID: the query
+ * is addressed by QDA_FASTRPC_DSP_UTILITIES_HANDLE, method 0.
+ */
+#define QDA_FASTRPC_TYPE_GET_DSP_INFO		0xFFFFFFFEU
+
+
+/* Handle of the DSP's utility calls, which include the capability query */
+#define QDA_FASTRPC_DSP_UTILITIES_HANDLE	0x2
+
+/* Status the DSP returns when it does not support the capability query */
+#define QDA_FASTRPC_DSP_UNSUPPORTED_API		0x80000414U
+
 /* Protection domains a request can be directed at */
 #define QDA_ROOT_PD			0
 #define QDA_USER_PD			1
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 9775f2d724a6..14d5c05ea0ea 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -19,7 +19,9 @@
  * @file_priv: DRM file private data
  *
  * The payload a query type does not use must be zero, so that a field given a
- * meaning later cannot already carry a value an older caller left in it.
+ * meaning later cannot already carry a value an older caller left in it. The
+ * check is therefore per type: the bytes a type defines are its own, and only
+ * the rest have to be zero.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -27,15 +29,25 @@ int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_pr
 {
 	struct qda_dev *qdev = qda_dev_from_drm(dev);
 	struct drm_qda_query *args = data;
-
-	if (!mem_is_zero(args->payload.reserved, sizeof(args->payload.reserved)))
-		return -EINVAL;
+	u8 *payload = args->payload.reserved;
 
 	switch (args->query_type) {
 	case QDA_QUERY_DSP_NAME:
+		/* Takes no input, so the whole payload must be zero */
+		if (!mem_is_zero(payload, sizeof(args->payload.reserved)))
+			return -EINVAL;
+
 		strscpy(args->payload.dsp_name, qdev->dsp_name,
 			sizeof(args->payload.dsp_name));
 		return 0;
+	case QDA_QUERY_DSP_CAPABILITIES:
+		if (!mem_is_zero(payload + sizeof(args->payload.cap),
+				 sizeof(args->payload.reserved) - sizeof(args->payload.cap)))
+			return -EINVAL;
+
+		return qda_get_dsp_capability(qdev, file_priv->driver_priv,
+					      args->payload.cap.attribute_id,
+					      &args->payload.cap.capability);
 	default:
 		return -EINVAL;
 	}
@@ -220,6 +232,45 @@ int qda_session_init_create(struct qda_session *session, struct qda_init_create_
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session);
 }
 
+/**
+ * qda_get_dsp_capability() - Read one DSP capability attribute
+ * @qdev: Device whose DSP to query
+ * @session: Session the query is issued on if the cache is still empty
+ * @attribute_id: Attribute to read
+ * @capability: Receives the value of the attribute
+ *
+ * The attributes are fetched from the DSP once per device and served from the
+ * cache afterwards, to every session. The cache is only written by a query
+ * that succeeded.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_get_dsp_capability(struct qda_dev *qdev, struct qda_session *session,
+			   u32 attribute_id, u32 *capability)
+{
+	int err;
+
+	if (attribute_id >= QDA_MAX_DSP_ATTRIBUTES)
+		return -EOVERFLOW;
+
+	guard(mutex)(&qdev->attr_lock);
+
+	if (!qdev->valid_attributes) {
+		err = qda_fastrpc_invoke(QDA_FASTRPC_TYPE_GET_DSP_INFO, qdev->dsp_attributes,
+					 session);
+		if (err == (int)QDA_FASTRPC_DSP_UNSUPPORTED_API)
+			return -EOPNOTSUPP;
+		if (err)
+			return err;
+
+		qdev->valid_attributes = true;
+	}
+
+	*capability = qdev->dsp_attributes[attribute_id];
+
+	return 0;
+}
+
 /**
  * qda_release_dsp_process() - Tear down a session's DSP process
  * @session: Session whose process is released
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index 4204b275e0a3..3cd678195b5b 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -22,6 +22,8 @@ int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_p
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 int qda_session_attach(struct qda_session *session, u32 pd_type, const char *name,
 		       u32 namelen);
+int qda_get_dsp_capability(struct qda_dev *qdev, struct qda_session *session,
+			   u32 attribute_id, u32 *capability);
 int qda_session_mem_map(struct qda_session *session, struct qda_mem_map_args *args);
 int qda_session_mem_unmap(struct qda_session *session, u32 map_handle);
 int qda_session_unmap(struct qda_session *session, struct qda_mapping *mapping);
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 31a642689852..eca30615635f 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -46,6 +46,7 @@ extern "C" {
 
 /* Query type definitions for drm_qda_query */
 #define QDA_QUERY_DSP_NAME		1
+#define QDA_QUERY_DSP_CAPABILITIES	2
 
 /**
  * struct drm_qda_query - Device information query structure
@@ -55,6 +56,10 @@ extern "C" {
  *                    one of the domain names the fastrpc devicetree binding
  *                    enumerates, for example "cdsp"
  *                    (output, QDA_QUERY_DSP_NAME)
+ * @payload.cap: DSP capability attribute (QDA_QUERY_DSP_CAPABILITIES)
+ * @payload.cap.attribute_id: Index of the attribute to read, as the DSP defines it
+ *                    (input)
+ * @payload.cap.capability: Value of that attribute (output)
  * @payload.reserved: Fixes the size of @payload; must be zero on input
  *
  * Used with DRM_IOCTL_QDA_QUERY to query a property of the device. One query
@@ -63,6 +68,9 @@ extern "C" {
  *
  * - QDA_QUERY_DSP_NAME: no input beyond @query_type, returns
  *   @payload.dsp_name.
+ * - QDA_QUERY_DSP_CAPABILITIES: takes @payload.cap.attribute_id, returns
+ *   @payload.cap.capability. Fails with -EOVERFLOW if the attribute is out of range,
+ *   and with -EOPNOTSUPP if the DSP does not support capability queries.
  *
  * The whole of @payload must be zero on input for every query type defined so
  * far; a query type added later may take input in its own member, but never in
@@ -76,6 +84,10 @@ struct drm_qda_query {
 	__u32 query_type;
 	union {
 		__u8 dsp_name[16];
+		struct {
+			__u32 attribute_id;
+			__u32 capability;
+		} cap;
 		__u8 reserved[28];
 	} payload;
 };

-- 
2.34.1

