Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8457C606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/vgQ4Nj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JeHHzEAu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC86410E61A;
	Mon, 28 Dec 2026 05:35:48 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E607510E61A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:35:37 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3oxYa106261
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Emq1y4lGeGKAb28INQfAUIislwIi2pAG2f/b0t/jB44=; b=N/vgQ4NjfCn7ZSX8
 lGl9uJn4iHQ7gqv+6MOfX/jTGBVYDkNjLk56wlPxU0/f0E2ASYx6pkAOOue3NQKn
 UG1FmZ86ph2hWFB8Y6m1Azgmd9lAkD5AmHhVWpZJjNlLP/CfRRGWNXZf0Au5k/L1
 JOzwnfymABmpUSttJPKMUedhv8CSStinBGT9LQfg3M1PpxqQxiCgIFdrChB8U/HX
 EHiDfBYv0HJEumfP0Yp0kUJz8CSccAovy7Mdl1ndvXIMI7J3AmiPQA88KTIHif25
 kC5UWZDIW6MhcBkf7lyyhaKynCBn1hun6vybCu6r+Z79PnMsMtDdyGoUVvetoXXa
 UfG/jA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp48xk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:35:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bbcb19c339so4842200a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436136; x=1799040936;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Emq1y4lGeGKAb28INQfAUIislwIi2pAG2f/b0t/jB44=;
 b=JeHHzEAur9/8bKVn98drOpJm5D+aYN0IeHfBxTDMeNHcINVMa35YxHGJnwVtkeTaxF
 OlAwRkVby87tTa2g6FDZRjoULW1te6VzTed0WmwqiHC5ZI1USGNl2/L8kewP/Tq0Uzhz
 4x9uFcC0HKeA2T/vPf3Oyl9PQmbYDbeK4ETOg4/CL8EaPgIq4T5HE6CGnhU4KzB6HrIx
 n2BCUYISlU0fVaK4r8AcG8B9TA9uer4rlKehinBvZ+0vK+k6iwZ+4+/mBiP0zyRVj+tH
 xD2P2n2rEa7gq0RToGlPv476nRovMBY+uDhWWI05MQrL8dR4VXPmsoymwWwP5PwuhH+8
 rhUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436136; x=1799040936;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Emq1y4lGeGKAb28INQfAUIislwIi2pAG2f/b0t/jB44=;
 b=CvtPhJao3DLdYxgbr9Fqd1gv3QJ7/3hhwR766j5Kltr8raybgJ/QtKFK/5ikvdDAyP
 UEj9Ys6Ms20fZ8ZHSTEMEOUCCt7n8w4XzNDbHUP3BYKAxaeOP/TwM7+lyekrsMDpvlL2
 wwkkuK3x0hFt8z2NuUKZIGUHiLdGD+M5nvdINDTJZoEwbKCbqTa44wjFoWU57lfTrY+6
 HRbUJgCQ0cGHUg3h4I/hE/appinzU6rYYukugYtQL+reyaU+BfgBPOKJAS8FHfVpEyav
 IYRxkRoVy2t07I5oE0m+ZrB2z56FsFb6VPZoFYKNsWEyNBRPmzhehqf3FPmUpMtkXweu
 GAmA==
X-Forwarded-Encrypted: i=1;
 AL+hErEtJg5agGCeKjaXNNUvVzlYf9uSHW+mDGSwRQv3zCGf2Vb6KF/bgTGA5s5uZvPGI8UB4mmJsb7AnW4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEFPPqvcpu2OozSyWj0L2v+ueAzxthKGwF3CHFGcO0W03d0OkMM
 EAqgjUXnvFkjKky7AzUQUvXumZYmHbfH6aY4q5l4nnvePyoOCRz522bjbuAU1+JCp7EShwi4CNo
 nsXd6MPOXoWGlqgHN0QomxsObQv9bTONYtbbcZsWQWSjLB7IWQYg+znlufX3dbUllSUVhVn0=
X-Gm-Gg: AZFdTZeb37E52NCSApO3H3DyWbIcpO3g5n8XmfUdrboeRmILi9TNgJE5Kxfz+5cNBY/
 6ZpNJeJFMf1I5G+LNVV+K61lSCX9iWzXWzQxqgfoAvcVSkYMal//iuSy94iBxYh6yVSeoKO7rzO
 RVGKDb3vVgCzC1awdKsdBC3wbuiR4INgHv2PVCKDQdSYaQ1dkwKG6a4p80xReNMZMZnXyOzPmbE
 PSNDDmpHHORnJ2BCI6TSbOqB9Xz0tzkOQvjybEt/ArIIBDmuY+Svum555QFrS/i6fu/X2xbKfgy
 fYbM+tPbrfOwY1o51ogUqOaSQ3tqiSQQ6yPFwRkyQ7XGvcJEbep+naPumzkocHjv/QvFH1Nnnf1
 2mkv3y8qrD4owxEbZAYNmj3Tr1emjTXDjZ0rhQfCUuRb17G5DQ+pnMpcJqthSWTRaJQ6qdMm1wx
 PMIj7eC+Vsd+GmEVQ=
X-Received: by 2002:a17:90b:478f:b0:3bb:7487:6390 with SMTP id
 98e67ed59e1d1-3bbbb48b57fmr11118785a91.17.1798436134764; 
 Sun, 27 Dec 2026 21:35:34 -0800 (PST)
X-Received: by 2002:a17:90b:478f:b0:3bb:7487:6390 with SMTP id
 98e67ed59e1d1-3bbbb48b57fmr11118751a91.17.1798436133843; 
 Sun, 27 Dec 2026 21:35:33 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.35.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:35:33 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:32 +0530
Subject: [PATCH v5 01/26] accel/qda: Add QDA driver documentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-1-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=24342;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=9tNelPx2komrj/6xfQuVKW4T8vOEojYdCiy3jJxEbqo=;
 b=PZne4K6mJrXIHu2O/3HjjWrKFnznhX+esy+7QhdaRPCp4q+tI0M7Dj9OUCIRa/f9Z8NUEJDCO
 qjZMwHjFe3xBOV5PHYIkRQQdTNE4bnXRV7VO6AFVQrXy+WjOAqjpoPO
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: p2Ltd3clMXy5wcqF3pijsPQYV-O8RdG0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfXyXEXrM+4jCVD
 +4O4BIXQAiAuZ7NlkEW+8VTq8SBPawrGY6VBVG0GVvFCJHQl/lYOOAMhQJoToBfQ+HrNTXMJH6t
 zqJaEUGwr7yPD1/EPGxPSuRiKcQE/5U/ebBXHADCU+NIVF5PRLzeL0BPNVbFhF26HpBsSkWcdJo
 +y42iCGzlMSpPlVvSr+uxStg+2aG9+Fsb3yRrrr3FMmxL4AAnY0/hLxa2SpauV3yxAl+v2j6/7k
 qYfXrUFJKMxmede2Bpihm1/k1tju2I3nFURygdfgskX0D3nZl8dZnwbXSmx6I9bX/7Aqi15UrK0
 tYVFP8+DPZuQqyuX92YQ6QgfxI/nkMxSt5wP8oAcGnq7xfVJgCNXJO3N0pCMP8GlI66Zr1uCL11
 p5xa+htpZLGjEy2QgPa6DHprcYz5WlejOcDK0WTjLIBYvgun/BwPHDO0hm0dhINq+PoqMWzHL0t
 DLuv6CPrA5ZqXVGlLCQ==
X-Proofpoint-GUID: p2Ltd3clMXy5wcqF3pijsPQYV-O8RdG0
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31f528 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=MZK1fEMpLwOpNhetWh8A:9 a=5JuQs1wouyp1-KTG:21 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX/kr4TzbIA6ee
 jeO4QUoZhZ49PYWBG4R/xB7S3fehI0MTZ27g1CfDKtZF+gA8fJkk2MnYA4KRqOP/yGRS2a79gSC
 8nD+esP76l7D5WP5paNw4BU3tFI1e3s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280020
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The QDA driver is intended to replace drivers/misc/fastrpc.c with a DRM
accel driver. Its design differs from the existing driver in ways that
reviewers need to see before reading the code: buffers are only ever
passed as GEM handles, each open file owns an IOMMU context bank, and
the legacy /dev/fastrpc-* interface is provided by a separate
compatibility module instead of by the core driver.

Add the documentation at the start of the series so that the rest of the
series can be reviewed against it. It describes the interface and the
behaviour of the completed driver, including the ioctls and the
compatibility module, rather than the state of the driver at this point
in the series.

Beyond the interface, the document states the rules that the
implementation has to follow and that are not visible from any single
file: what a buffer pins, when a context bank is returned to the free
pool, which sections run under drm_dev_enter(), which requests may not
give up on the DSP because the memory behind them is released as soon
as they return, and the order in which the driver tears down when the
DSP channel goes away. It also states where the privilege boundaries
are, so that the node permissions needed to create a signed DSP
process, and the capability needed to attach to a DSP-resident
protection domain, are documented rather than implied by the code.

The document also points to the open source user space, the FastRPC
library and the QAIC compiler, used to exercise the driver.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 Documentation/accel/index.rst     |   1 +
 Documentation/accel/qda/index.rst |  13 ++
 Documentation/accel/qda/qda.rst   | 399 ++++++++++++++++++++++++++++++++++++++
 MAINTAINERS                       |   9 +
 4 files changed, 422 insertions(+)

diff --git a/Documentation/accel/index.rst b/Documentation/accel/index.rst
index cbc7d4c3876a..5901ea7f784c 100644
--- a/Documentation/accel/index.rst
+++ b/Documentation/accel/index.rst
@@ -10,4 +10,5 @@ Compute Accelerators
    introduction
    amdxdna/index
    qaic/index
+   qda/index
    rocket/index
diff --git a/Documentation/accel/qda/index.rst b/Documentation/accel/qda/index.rst
new file mode 100644
index 000000000000..013400cf9c25
--- /dev/null
+++ b/Documentation/accel/qda/index.rst
@@ -0,0 +1,13 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+==================================
+accel/qda Qualcomm DSP Accelerator
+==================================
+
+The QDA driver provides a DRM accel based interface for Qualcomm DSP offload.
+It uses the FastRPC protocol and integrates with DRM and GEM infrastructure
+for device and buffer management.
+
+.. toctree::
+
+   qda
diff --git a/Documentation/accel/qda/qda.rst b/Documentation/accel/qda/qda.rst
new file mode 100644
index 000000000000..649115442bcd
--- /dev/null
+++ b/Documentation/accel/qda/qda.rst
@@ -0,0 +1,399 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+=====================================
+Qualcomm DSP Accelerator (QDA) Driver
+=====================================
+
+Introduction
+============
+
+The QDA driver is a DRM accel driver for Qualcomm's Hexagon DSPs. It provides
+an interface for offloading workloads such as AI inference, computer vision,
+audio processing and sensor processing to the DSPs on Qualcomm SoCs. It
+speaks the FastRPC protocol to the DSP over RPMsg and uses the DRM GEM and
+PRIME infrastructure for buffer management.
+
+The driver binds to the devicetree nodes described by
+``Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml``.
+
+Relationship to the FastRPC Driver
+==================================
+
+Qualcomm SoCs currently offload DSP work through ``drivers/misc/fastrpc.c``,
+a misc character device driver that predates the DRM accel subsystem. QDA is
+intended to replace it.
+
+To keep existing user space working, the ``qda_fastrpc_shim`` module
+(``CONFIG_DRM_ACCEL_QDA_FASTRPC_SHIM``) registers the same
+``/dev/fastrpc-<dsp>`` (and, where applicable, ``/dev/fastrpc-<dsp>-secure``)
+device nodes and translates the legacy ioctls onto QDA sessions. The shim
+holds only the legacy ABI handling; the protocol, buffer and session logic
+all live in the QDA core.
+
+QDA and ``CONFIG_QCOM_FASTRPC`` bind the same devicetree nodes and create the
+same device nodes, so the two drivers are mutually exclusive: ``QCOM_FASTRPC``
+depends on ``DRM_ACCEL_QDA=n``. This Kconfig dependency is between the two
+*drivers*; it does not apply to the shim.
+
+With QDA and the shim built, a DSP domain therefore has both interfaces at
+once: one ``/dev/accel/accelN`` node and the legacy ``/dev/fastrpc-*``
+node or nodes. Both are backed by the same QDA core and the same DSP channel.
+A session is one open file. Sessions are never shared between the two
+interfaces, and a buffer or a DSP process created on one file is not
+reachable from another, whichever node it was opened from. Once the shim has
+reached parity with the legacy ABI, ``drivers/misc/fastrpc.c`` is to be
+removed.
+
+The shim keeps the legacy secure and non-secure node model. A DSP domain is
+secure unless its devicetree node has ``qcom,non-secure-domain``. ADSP, MDSP
+and SDSP get a single node, ``/dev/fastrpc-<dsp>`` or
+``/dev/fastrpc-<dsp>-secure`` according to the domain. CDSP and GDSP, which
+support unsigned protection domains, always get both nodes. On a secure
+domain, a client that opened the non-secure node may only create an unsigned
+protection domain, and only on a DSP that supports them. As in the legacy
+driver, access to either node is controlled by the node's file permissions.
+
+Architecture
+============
+
+The QDA driver consists of the following blocks:
+
+1.  **Core driver** (``qda_drv``): device registration, per-open session
+    state and DRM accel integration.
+2.  **Transport** (``qda_rpmsg``): binds to the DSP's RPMsg channel and sends
+    and receives FastRPC messages.
+3.  **SoC data** (``qda_soc``): per-SoC parameters such as the position of
+    the stream ID in a DSP address and the supported DMA address width.
+4.  **Context banks** (``qda_cb``): a platform device for each
+    ``qcom,fastrpc-compute-cb`` child node of the DSP's devicetree node.
+    Each such device owns one SMMU context bank and is the device that
+    buffers are allocated from. No driver binds to it: the driver sets its
+    DMA configuration up itself, which is what gives it its IOMMU domain. A
+    context bank whose SMMU has not probed yet defers the channel probe; one
+    that cannot be configured at all is dropped, and the channel comes up
+    with the remaining banks. The context bank devices are created before
+    the accel device is registered and destroyed after it is unplugged, so
+    user space can never reach a context bank that does not exist.
+5.  **Memory manager** (``qda_memory_manager``, ``qda_memory_dma``): tracks
+    the context banks and allocates DMA-coherent memory from the one
+    assigned to a session.
+6.  **GEM** (``qda_gem``, ``qda_prime``): GEM buffer objects, mmap and PRIME
+    import.
+7.  **FastRPC core** (``qda_fastrpc``): argument marshalling, invocation
+    contexts and the DSP process management calls.
+8.  **Legacy interface** (``qda_legacy_ops``, ``qda_fastrpc_shim``): the
+    compatibility layer described above. The shim is a separate module, so
+    the entry points it may call are collected in one exported table rather
+    than reached individually; that way the driver does not depend on the
+    shim, and neither has to reimplement what the other does.
+
+Memory Management
+=================
+
+Buffers are GEM objects backed by DMA-coherent memory allocated through the
+session's context bank device, so their DMA address is an address in that
+context bank's SMMU address space.
+
+A session is one open file: either an ``/dev/accel/accel*`` file or, with
+the shim, a ``/dev/fastrpc-*`` one. It is assigned one context bank on its
+first buffer allocation or import. If no context bank can take it, the
+operation fails with ``-EBUSY``.
+
+A context bank is exclusive to one session, so one session cannot reach
+another's buffers through an address the DSP accepts. The ADSP is the one
+exception: it has too few context banks to give every process one, and the
+FastRPC daemons hold a session each, so its last context bank serves up to
+five sessions rather than refuse them. Those sessions share that bank's SMMU
+address space, and the DSP sees them under the same stream ID, so they are
+not isolated from each other. A bank that may be shared is only used once
+every exclusive bank is taken, so sessions are kept apart for as long as
+there is a bank to keep them apart in.
+
+Buffer arguments to every ioctl are identified by a GEM handle together with
+an offset and a length within that buffer. No ioctl takes a user pointer to
+buffer contents or a DMA-BUF file descriptor. To use a buffer from another
+driver, user space imports its DMA-BUF with ``DRM_IOCTL_PRIME_FD_TO_HANDLE``
+first. Imported buffers must be contiguous in the context bank's address
+space, because the DSP is given a single base address per buffer; other
+imports are rejected.
+
+Every offset and length is checked against the size of the named buffer, and
+an argument that has no buffer never carries an address to the DSP.
+
+The DSP manages its own virtual address space. The AP side only maps buffers
+into the SMMU context bank through the DMA API, so QDA does not use
+``drm_gpuvm``.
+
+Lifetime and Teardown
+=====================
+
+The DSP channel can disappear at any time, and buffers can outlive the file
+they were allocated from, so the driver follows one set of rules:
+
+* A GEM object holds a reference on the context bank it was allocated from,
+  and on that context bank's device. A context bank is returned to the free
+  pool only once the last buffer allocated or imported from it is gone, even
+  if the session that owned it has already been closed. This is the normal
+  case on process exit, where file descriptors are closed in ascending order
+  and the device node is closed before the DMA-BUFs taken from it.
+* A DSP mapping made with ``DRM_IOCTL_QDA_REMOTE_MMAP`` holds a reference on
+  the buffer it maps, so the buffer cannot be freed while the DSP still has
+  it mapped. Closing the GEM handle while a mapping exists is allowed; the
+  memory is released when the mapping is removed, at the latest when the
+  file is closed.
+* Closing the file releases the DSP process, and the DSP drops every mapping
+  it held for that process, so the mappings a session still has are not
+  taken down one by one first: the DSP refuses an unmap issued for a process
+  that is going away, and releasing the buffer after such a refusal would
+  leave the DSP using memory that has been freed. The buffers are released
+  once the process has gone.
+* A request that takes DSP-side state down - releasing a process, removing a
+  mapping - is waited for uninterruptibly, because the memory behind it is
+  released as soon as the request returns and the close of a killed client
+  runs with a fatal signal already pending. That wait is bounded by a
+  timeout, so a DSP that never answers cannot hang the exiting task.
+* Everything the driver needs for the lifetime of the accel device, the
+  memory manager and its locks included, shares the ``drm_device``
+  lifetime rather than the lifetime of the RPMsg binding.
+* An ioctl runs inside a ``drm_dev_enter()`` section while it touches device
+  resources, but not while it waits for the DSP, so an unplug is never
+  stalled behind a DSP round trip. A wait that is interrupted by an unplug
+  fails with ``-EPIPE``.
+* On RPMsg removal the driver unplugs the accel device first, so no new
+  ioctl can start, then fails the invocations that are still outstanding,
+  then flushes the work that completes them, then releases the context banks
+  and finally the memory manager. Nothing is freed while an ioctl can still
+  reach it.
+
+User-Space API
+==============
+
+The driver exposes the following ioctls, defined in
+``include/uapi/drm/qda_accel.h``. Every argument structure has a fixed size,
+and fields that the selected operation does not use must be zero. The driver
+rejects a non-zero value in an unused field, and an unknown selector, with
+``-EINVAL``, so user space can rely on an error rather than on silently
+ignored input when it runs on an older kernel.
+
+``DRM_IOCTL_QDA_QUERY``
+    Query a property of the DSP selected by ``query_type``. The payload of
+    each query type is a member of a fixed-size union, documented in the
+    UAPI header together with the fields that type uses, so adding a query
+    type never changes the size or layout of the structure.
+
+    ``QDA_QUERY_DSP_NAME`` returns the domain name (for example ``cdsp``),
+    which is how user space picks the right ``/dev/accel/accel*`` node.
+    ``QDA_QUERY_DSP_CAPABILITIES`` returns the value of the DSP capability
+    selected by ``attribute_id``. Capabilities are cached per device after
+    the first successful query and the cache is dropped when the DSP
+    restarts.
+
+``DRM_IOCTL_QDA_GEM_CREATE``
+    Allocate a GEM buffer object and return its handle.
+
+``DRM_IOCTL_QDA_GEM_MMAP_OFFSET``
+    Return the offset to pass to ``mmap()`` on the accel file descriptor to
+    map a GEM buffer object. Imported buffers cannot be mapped this way.
+
+``DRM_IOCTL_QDA_REMOTE_SESSION_CREATE``
+    Create a user process on the DSP from an ELF image given as a GEM handle.
+    The kernel does not parse, relocate or execute the image; it hands it to
+    the DSP, which enforces its own signing policy.
+
+    As in the legacy driver, the right to create a signed process comes from
+    the permissions of the device node that was opened, not from a
+    capability. The accel node corresponds to the legacy secure node: a
+    client that can open ``/dev/accel/accel*`` may create a signed or an
+    unsigned process, so distributions should give it the same permissions
+    they give ``/dev/fastrpc-<dsp>-secure``. Clients that should be limited
+    to unsigned processes use the shim's non-secure node.
+
+``DRM_IOCTL_QDA_REMOTE_MMAP`` / ``DRM_IOCTL_QDA_REMOTE_MUNMAP``
+    Create or remove a persistent mapping of a buffer in the DSP's address
+    space. ``request`` selects between mapping a whole buffer, optionally at
+    a hinted address (``QDA_REQUEST_MMAP``), and mapping a region with SMMU
+    attributes (``QDA_REQUEST_MEM_MAP``).
+
+    ``DRM_IOCTL_QDA_REMOTE_MMAP`` returns a mapping handle. The unmap takes
+    that handle, not an address and a length, so the driver does not have to
+    trust user space to describe a mapping it already knows about.
+
+    A mapping holds a reference on the buffer it maps, so the GEM handle may
+    be closed while the mapping exists. Mappings that are still present when
+    the file is closed are dropped by the DSP when it releases the session's
+    process, and their buffers are released after that.
+
+``DRM_IOCTL_QDA_REMOTE_INVOKE``
+    Call a method on the DSP. This is the main execution primitive.
+
+    The scalars value ``sc`` selects the method and describes the arguments:
+    bits 28..24 are the method index, bits 23..16 the number of input
+    buffers, bits 15..8 the number of output buffers, bits 7..4 the number
+    of input handles and bits 3..0 the number of output handles. ``args``
+    points to an array with one entry per argument, in that order, each
+    naming a buffer by GEM handle together with an offset and a length
+    within it.
+
+    The handles must stay open for the duration of the call. Buffers are
+    given to the DSP by their SMMU addresses, so they do not need a prior
+    ``REMOTE_MMAP``; use ``REMOTE_MMAP`` for buffers the DSP keeps using
+    across calls.
+
+    The call is synchronous. The ioctl returns once the DSP has replied,
+    with the DSP's own status translated to an errno, so there is no
+    submit-and-fence step: unlike the other accel drivers this UAPI has no
+    job, queue or syncobj objects.
+
+    Remote handle 1 is reserved for the process and protection domain
+    management calls the kernel issues itself. An invocation on it from user
+    space is rejected with ``-EPERM``.
+
+``DRM_IOCTL_QDA_REMOTE_SESSION_ATTACH``
+    Attach the session to an existing protection domain instead of creating
+    a user process: ``QDA_ATTACH_ROOT_PD``, ``QDA_ATTACH_AUDIO_PD`` or
+    ``QDA_ATTACH_SENSORS_PD``. These domains have no node-permission
+    equivalent on a single accel node, so an attach requires
+    ``CAP_SYS_ADMIN``. It fails with ``-EBUSY`` if a process has already been
+    created on the session, and a create on a session that has attached
+    fails the same way. The first Audio PD attach on a device additionally
+    hands the DSP the remote heap reserved for it in the devicetree; later
+    attaches reuse it.
+
+``DRM_IOCTL_QDA_SET_OPTION``
+    Set a session option. ``QDA_SET_OPTION_POLL_MODE`` switches a dynamic
+    invocation in a user PD between waiting for an interrupt-based reply and
+    polling shared memory for completion, trading CPU cycles for lower
+    round-trip latency. Rejected with ``-EOPNOTSUPP`` on DSPs that do not
+    support polling, and silently falls back to waiting for an invocation
+    whose payload the DSP cannot write the completion flag into.
+
+Usage Example
+=============
+
+The kernel never takes machine code. A compute kernel is a function in a
+shared object built for the DSP and loaded *by the DSP*; QDA carries only the
+request to load it and the requests to call into it. Every step below is a
+call the client makes itself - the driver issues nothing on a client's behalf
+except the process create and release.
+
+Assume a compiled ``libexample_skel.so`` providing ``example_sum(in, out)``,
+which reads one buffer and writes another.
+
+1.  **Pick the node.** Open each ``/dev/accel/accel*`` in turn and issue
+    ``DRM_IOCTL_QDA_QUERY`` with ``QDA_QUERY_DSP_NAME``; keep the one whose
+    name is the wanted domain, for example ``cdsp``::
+
+        fd = open("/dev/accel/accel0", O_RDWR);
+        q = { .query_type = QDA_QUERY_DSP_NAME };
+        ioctl(fd, DRM_IOCTL_QDA_QUERY, &q);     /* q.dsp_name == "cdsp" */
+
+2.  **Create the DSP process.** The DSP's process loader needs its own ELF
+    image, a separate artefact from the compute kernel. Put it in a buffer
+    and hand the handle over::
+
+        c = { .size = elf_size };
+        ioctl(fd, DRM_IOCTL_QDA_GEM_CREATE, &c);
+        o = { .handle = c.handle };
+        ioctl(fd, DRM_IOCTL_QDA_GEM_MMAP_OFFSET, &o);
+        p = mmap(NULL, elf_size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, o.offset);
+        memcpy(p, elf_image, elf_size);
+
+        init = { .filehandle = c.handle, .filelen = elf_size };
+        ioctl(fd, DRM_IOCTL_QDA_REMOTE_SESSION_CREATE, &init);
+
+    The kernel does not parse, relocate or execute the image; the DSP does,
+    and applies its own signing policy to it.
+
+3.  **Load the shared object.** This is where the compute kernel arrives on
+    the DSP, and it happens through ``DRM_IOCTL_QDA_REMOTE_INVOKE`` like any
+    other call - there is no dedicated ioctl for it. Remote handle 0 is the
+    DSP's loader interface; invoking its open method with the name of the
+    shared object returns a remote handle for that object, which later
+    invocations use::
+
+        /* name in an input buffer, returned handle in an output buffer */
+        args[0] = { .handle = name_bo,   .offset = 0, .length = strlen(name) + 1 };
+        args[1] = { .handle = handle_bo, .offset = 0, .length = sizeof(__u32) };
+        inv = { .handle = 0, .sc = SC(OPEN, 1, 1, 0, 0), .args = args };
+        ioctl(fd, DRM_IOCTL_QDA_REMOTE_INVOKE, &inv);
+        example_handle = *(__u32 *)handle_bo_map;
+
+    The DSP resolves and loads ``libexample_skel.so`` itself, from its own
+    search path or from a file the client has mapped for it with
+    ``DRM_IOCTL_QDA_REMOTE_MMAP``. The kernel sees only the name.
+
+4.  **Allocate the argument buffers.** Each is a GEM object, created as in
+    step 2 or imported from another driver with
+    ``DRM_IOCTL_PRIME_FD_TO_HANDLE``. There is no bind step: a buffer is
+    reachable by the DSP for the duration of an invocation that names it,
+    because the invocation carries its SMMU address.
+
+5.  **Call the compute kernel.** One ``args`` entry per argument, in the
+    order the scalars word describes, each naming a buffer by handle with an
+    offset and a length inside it::
+
+        args[0] = { .handle = in_bo,  .offset = 0, .length = n * sizeof(int) };
+        args[1] = { .handle = out_bo, .offset = 0, .length = n * sizeof(int) };
+        inv = { .handle = example_handle,
+                .sc = SC(SUM, 1, 1, 0, 0),      /* 1 input, 1 output buffer */
+                .args = args };
+        ioctl(fd, DRM_IOCTL_QDA_REMOTE_INVOKE, &inv);
+
+    The ioctl returns when the DSP has replied, so there is nothing to wait
+    on afterwards: on return the output buffer holds the result and a client
+    that mapped it simply reads it. A DSP-side failure is returned as an
+    errno.
+
+6.  **Keep a buffer mapped, if it is reused.** A buffer the DSP uses across
+    many calls - a weight blob, or the shared object file itself - is mapped
+    once with ``DRM_IOCTL_QDA_REMOTE_MMAP`` and removed with
+    ``DRM_IOCTL_QDA_REMOTE_MUNMAP`` and the handle that returned.
+
+7.  **Clean up.** Closing ``fd`` releases the DSP process, which makes the DSP
+    drop any mapping still present, and frees the session's buffers and its
+    context bank. ``DRM_IOCTL_QDA_REMOTE_SESSION_RELEASE`` does the process
+    part on its own.
+
+Steps 3 and 5 are the same ioctl with a different remote handle, which is the
+whole of the execution model: an invocation is a synchronous remote procedure
+call rather than a submission.
+
+DSP Restart
+===========
+
+When the DSP's RPMsg channel goes away, for example because the remote
+processor is stopped or crashes, invocations still waiting for a reply fail
+with ``-EPIPE`` and later ioctls fail with ``-ENODEV``. The DSP comes back
+as a new accel device, possibly with a different minor number, so user space
+has to close the file descriptor and repeat discovery. Cached DSP
+capabilities are dropped with the device, so a query on the new device
+reaches the DSP again.
+
+Debugging
+=========
+
+The driver's debug messages use the DRM driver debug category. Enable them
+with:
+
+.. code-block:: bash
+
+    echo 0x2 > /sys/module/drm/parameters/debug
+
+or, where ``drm`` is built in, with ``drm.debug=0x2`` on the kernel command
+line.
+
+Testing
+=======
+
+The driver is exercised with the ``fastrpc_test`` utility from the
+open-source FastRPC user-space library, built with the open-source QAIC IDL
+compiler:
+
+* FastRPC library: https://github.com/qualcomm/fastrpc
+* QAIC compiler: https://github.com/qualcomm/QAIC
+
+For example, to run the tests on the CDSP with an unsigned process domain:
+
+.. code-block:: bash
+
+    fastrpc_test -d 3 -U 1 -t linux -a v68
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..16b8b12ba3f4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23502,6 +23502,15 @@ S:	Supported
 F:	Documentation/devicetree/bindings/crypto/qcom-qce.yaml
 F:	drivers/crypto/qce/
 
+QUALCOMM DSP ACCELERATOR (QDA) DRIVER
+M:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
+M:	Srinivas Kandagatla <srini@kernel.org>
+L:	linux-arm-msm@vger.kernel.org
+L:	dri-devel@lists.freedesktop.org
+S:	Supported
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/accel/qda/
+
 QUALCOMM EMAC GIGABIT ETHERNET DRIVER
 M:	Timur Tabi <timur@kernel.org>
 L:	netdev@vger.kernel.org

-- 
2.34.1

