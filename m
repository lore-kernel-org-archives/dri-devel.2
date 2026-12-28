Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FEF606A683
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMDcW+z5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EXsFCdds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47DE410E987;
	Mon, 28 Dec 2026 05:39:01 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2511B10E976
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:46 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pO4Z3069298
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ++goCZu1ePcI/IGATXudAThs0+1VpmUsjByf5Gh4lK4=; b=LMDcW+z5/jrpT5Eq
 0u0ddAojEVWmfQym4B3LO1qCorY6wtvm1xNMM02UJ16u7Zae7BFqKHCdF9+UfJUn
 ee2sOStrcMfA7GtVk5J0ueaKz4t4DhTKkYMfThqbaFAZrrlkByor3HA3lXGab/nw
 g9X85GIhz6T1jXgIgM8XJKRdgu4JjhDF3YbfwnqKREIgPGYdBMbgb7vOwfMe6lbd
 PgoK66UXcO64Yn9/zAleT/pKHMNnnIhPzjAnwqNrs1pZpA+yZINPpJIv7M0H4UtH
 rlmz5xrkMtOz+/31O2Wwvn714l+l4swXJjK3sypxEhYmBrfh+HSI285fku9gYBb8
 nqWUbw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6c4gr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:44 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bc3799ae1bso1903869a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436324; x=1799041124;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=++goCZu1ePcI/IGATXudAThs0+1VpmUsjByf5Gh4lK4=;
 b=EXsFCddsPCNw0c1bqOIDroMkPoGwxVZhF0M76YFSYlo8LsMceAq8E+bRHSR6+tLIWF
 9jBzTsXpIEDyNEDXxOQmQz05uGmtn5Nr9ap60ArI+TfpzlW/6eHoADn488aySrHiFDMy
 E7IVYeZJH1zWMuiLX7lU//GsyFyhn/P66xzWvJSBYLnYPA2doYnAlSzKF/UrRgG9a9Yg
 k0PSEfaXC4tTfcfphHbXrZL3AgbBFquH3/lir0Qv1lmZMaoSdG8dhvzreAUwDoYO64Fp
 c6tFgIA3D+7mpHJGfLHH34t+5KhKROrU3D9ynb1kC7BkenOywKTOnUiZ9n+kjaZDd6up
 o2jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436324; x=1799041124;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=++goCZu1ePcI/IGATXudAThs0+1VpmUsjByf5Gh4lK4=;
 b=cYvrklGg8Uu2b3ckC4YoZcgP2qs96k5KNtyceYtTU46UZfZfyOvz6o2JP159gJEAW8
 b1xvpOnzBjUEoQVRLGUCLKxsTa66mc2pC/Vd8g+BF6x8pw49sT0jPzVAtjBW+dt71FYP
 u09rqqN018ZdydHLRiCZPYR1rBVGqePMA4uoBIq8GNhbVtw3v2oBld8VuSanPU52HFm9
 JZexFLgEiTvhO5tMm2ZE9XbXbtFXGaLBzY7IMlHr1kHw0MVg+CrPLlVN5JG70+AXlqpa
 TzDCR7c0TdpFXmg/s3RaZj7DFx4YIKl01QSur6MPlcV1DEQibB0mUVhP5TO9CsRIcnEU
 6EEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEgV/3EU0/mPV1OSQfM/IZOHW7ZwkCA9/tbz6b9CdWe2Yykw3CNGpiDQZcu9WyakbBV1S7nnPDOzCw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhMSDmSrhd5N1F6J/fJbhrlARv3D/jzNTASwOuoTSb6xErl5dE
 NYNiVo/bH2DH4uT2KOy82DYe4xY4L7NFLJwbEjz23Q9HlNJX0rglOf+nxGfggteJB0qgmckyqBG
 L5N0wJkcJoJeAbVnUe51Mt+J0uYNIxCCz1/M0F8dFT5oMtezCgShldiGSBh+vbckd6uRzvXk=
X-Gm-Gg: AZFdTZd8clP9wN+a0XCGQRNRPc6tPHaC+DcSBPY5On6JOXMGxq7HfIbljmaSHWMoH9i
 AB7GTtUvoP8/XXblVxnscBirha9QpaRJjxAtFEfH/kJVmcMozjKMapnHXo/Z1naIkqY7MpD0ZdD
 lvToW9XIwgDv0/arZG0pZGmEFez1Tk8a0wdvJCdaCsqbavd2q5fH9wK6rce34FMb0ZHEeC944ic
 xGt3wOeUFCuE7hEmP66MclR+J6j70iAMFAUpc3WYaQBJK7kkVFYao1neccMGM6QXunOntGnGbX/
 nJNpuy8MmzEkHX1thY4kqSr8b4OkNx9xBVID7s/9ZxjqccSucIVr9YGmYj+8huAMNXgzBR7gg00
 BSpunX7gG5DCARQ5bR8hcCUmSgSwK2eJ1HxaJUE6DgFm14WF4b1WaKuohmPgn7axVn48+PaEqM4
 wmJJANdFbrOOWVAt0=
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id
 98e67ed59e1d1-3bbcdfa16d1mr13966427a91.43.1798436323399; 
 Sun, 27 Dec 2026 21:38:43 -0800 (PST)
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id
 98e67ed59e1d1-3bbcdfa16d1mr13966414a91.43.1798436322722; 
 Sun, 27 Dec 2026 21:38:42 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:38:42 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:50 +0530
Subject: [PATCH v5 19/26] accel/qda: Add remote memory map and unmap to the
 legacy shim
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-19-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=29045;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=heVtwRrH8wMr+XkiXjrtpk9FthX8DOFM+QWfV9ttNwo=;
 b=7zfVFonuBgl7Y/gG5VxP0pY8DL64uZ3Nfz5pEehsIaNbvf0vP75Rnlnd9G7E/abKGMv3y0H9y
 L4ej9mxpLCYDBnJ+QTKm5ExO0Ezi2BUgkZ+YFVJutHlzlfoa7CULDj3
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: gRSxAut2Rc0K4c9Wlm3metuWiLoO3-Ic
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfXy1hOtgYTEmOI
 TpEJ8hZcQriuUYLimWijYtgNjs++ufxuwGzWB+MXguqqq7F3D/E+ixDG/zPktOvUKtdcmFERdhD
 GMfH5CAyijX3cLf0b4DzPfoBR8smg7M=
X-Proofpoint-GUID: gRSxAut2Rc0K4c9Wlm3metuWiLoO3-Ic
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX7ZtzOo8Tfwul
 /ouPhreU8Dhiahlyljjb+LCcb1kLp5aiV1DxmIv+RQln4og0NfSU4IUpiRvJojEpmt2JoIUjwyA
 +rLWdOCTpJu27vHLSqNAD1WwJqEiOU4wLGdVkNqBuP2WtQMFj8KOUGdEa78nE7bAKADrvBj3rOZ
 NLJDgH5OVsidRcbV3tQ+6JPeXm5/BONuLjVSB2ypnZ/r3I11Bfe5bLjqc9JLoOJgkegZi5bbnxw
 kUPMq+t1c6vHnbCh2ss1W5n59Gg8/AOzCG6IUvhH7n6nv8lkqfRis6O884F6Gb4w17q/Kf57YCF
 EVoqp43io30/zMNi1DEshG2Aw9wa9cv9UbWf2p1cBslaWvZY3KKhmNL7hqsthIPVi2Mn6sthlXf
 A6lFNYil374ipx0E10gDsDUDFQA2siAdcadZUZ8dEGaHnDrJBql/KvwW/XqVi3qPnspR9wyw7hV
 t4DZG+Ovo9LB52HPfLw==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b31f5e5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=owSvJ2B0V0V9BCrqVsQA:9 a=JzM0dAsNTD_i_2nN:21
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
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

Applications written for the /dev/fastrpc-* interface name buffers by
file descriptor rather than GEM handle, and have no handle table to
keep a mapped buffer alive between the map and unmap calls. Serve the
four legacy map and unmap ioctls by importing the descriptor as usual,
and track the live mapping on the open file so the buffer stays
referenced for as long as the DSP has it mapped, exactly the job a GEM
handle does for the native UAPI.

The buffer reaches the shared mapping code already imported, in place
of a handle. As for a buffer named by handle, it must be mapped in the
calling session's context bank, since a descriptor can name a buffer
another session exported, and the requested length must fit in it.

Two lists are kept per open file, since the two legacy unmap paths name
a mapping differently: MUNMAP only ever gets back the address map
returned, while MEM_UNMAP uses the file descriptor as the identifier
the DSP tracks the buffer by. Both lists map a legacy identifier onto
the mapping handle the driver returned, and nothing more: the address
and length a caller supplies are only ever a lookup key, never
something the DSP is told, because the driver already recorded what it
mapped. MUNMAP with a length that does not match the mapping is
refused, the same descriptor cannot be mapped twice with MEM_MAP, as
the DSP could not tell the two apart on unmap, and a negative buffer
offset is refused.

If the DSP cannot unmap a mapping, it stays recorded so the unmap can
be retried. If the mapping cannot be reported back to the caller, it
is taken down again rather than left unreachable. Closing the file
releases the DSP process, which makes the DSP drop every mapping it
held for it, so the buffers are released with the session.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_fastrpc.c      |  40 +++--
 drivers/accel/qda/qda_fastrpc.h      |  17 ++
 drivers/accel/qda/qda_fastrpc_shim.c | 293 +++++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_ioctl.c        |  94 ++++++++---
 drivers/accel/qda/qda_ioctl.h        |   3 +
 drivers/accel/qda/qda_legacy_ops.c   |  77 +++++++++
 drivers/accel/qda/qda_legacy_ops.h   |  23 +++
 7 files changed, 511 insertions(+), 36 deletions(-)

diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 636448d9cee6..2c83904ed29a 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -799,7 +799,7 @@ void qda_fastrpc_flush_pending(struct qda_dev *qdev)
  */
 void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 {
-	struct drm_qda_mem_map *margs = argp;
+	struct qda_mem_map_args *map_args = argp;
 	struct qda_fastrpc_map_rsp_msg *rsp;
 	int idx;
 
@@ -816,7 +816,7 @@ void qda_fastrpc_return_result(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 
 	rsp = (struct qda_fastrpc_map_rsp_msg *)
 	      ((u8 *)to_qda_gem_obj(ctx->gem_objs[idx])->virt + ctx->args[idx].offset);
-	margs->vaddrout = rsp->vaddrout;
+	map_args->map.vaddrout = rsp->vaddrout;
 }
 
 /**
@@ -1126,19 +1126,33 @@ static int qda_fastrpc_prepare_args_init_create(struct qda_fastrpc_invoke_ctx *c
  * buffer is held by the context until the request is done, so that closing its
  * handle meanwhile cannot free memory the DSP is being told to map. The
  * region must fit in the buffer, as the DSP would otherwise map past its end.
+ *
+ * A caller with no handle table supplies the buffer already imported. It is
+ * checked as a buffer named by handle would be: an fd can name a buffer that
+ * another session exported, which resolves to the original object, still
+ * mapped in that session's context bank.
  */
-static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct drm_qda_mem_map *margs,
+static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct qda_mem_map_args *args,
 			    struct qda_phy_page *pages)
 {
+	struct drm_qda_mem_map *margs = &args->map;
 	struct qda_gem_obj *qda_gem_obj;
 	int err;
 
-	if (!margs->handle)
-		return -EINVAL;
+	if (args->obj) {
+		if (to_qda_gem_obj(args->obj)->iommu_dev != ctx->session->assigned_iommu_dev)
+			return -EACCES;
 
-	err = get_gem_obj_from_handle(ctx, margs->handle, &ctx->map_obj);
-	if (err)
-		return err;
+		drm_gem_object_get(args->obj);
+		ctx->map_obj = args->obj;
+	} else {
+		if (!margs->handle)
+			return -EINVAL;
+
+		err = get_gem_obj_from_handle(ctx, margs->handle, &ctx->map_obj);
+		if (err)
+			return err;
+	}
 
 	qda_gem_obj = to_qda_gem_obj(ctx->map_obj);
 	if (margs->size > qda_gem_obj->size)
@@ -1159,7 +1173,8 @@ static int setup_mmap_pages(struct qda_fastrpc_invoke_ctx *ctx, struct drm_qda_m
  */
 static int qda_fastrpc_prepare_args_map(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 {
-	struct drm_qda_mem_map *margs = argp;
+	struct qda_mem_map_args *map_args = argp;
+	struct drm_qda_mem_map *margs = &map_args->map;
 	struct qda_fastrpc_map_req_msg *req;
 	struct qda_gem_obj *kernel_gem;
 	u8 *gv;
@@ -1188,7 +1203,7 @@ static int qda_fastrpc_prepare_args_map(struct qda_fastrpc_invoke_ctx *ctx, void
 	req->vaddr = margs->vaddrin;
 	req->num = sizeof(struct qda_phy_page);
 
-	err = setup_mmap_pages(ctx, margs, (struct qda_phy_page *)(gv + off_pages));
+	err = setup_mmap_pages(ctx, map_args, (struct qda_phy_page *)(gv + off_pages));
 	if (err)
 		goto out_put;
 
@@ -1212,7 +1227,8 @@ static int qda_fastrpc_prepare_args_map(struct qda_fastrpc_invoke_ctx *ctx, void
  */
 static int qda_fastrpc_prepare_args_mem_map(struct qda_fastrpc_invoke_ctx *ctx, void *argp)
 {
-	struct drm_qda_mem_map *margs = argp;
+	struct qda_mem_map_args *map_args = argp;
+	struct drm_qda_mem_map *margs = &map_args->map;
 	struct qda_fastrpc_mem_map_req_msg *req;
 	struct qda_gem_obj *kernel_gem;
 	u8 *gv;
@@ -1252,7 +1268,7 @@ static int qda_fastrpc_prepare_args_mem_map(struct qda_fastrpc_invoke_ctx *ctx,
 	req->num = sizeof(struct qda_phy_page);
 	req->data_len = 0;
 
-	err = setup_mmap_pages(ctx, margs, (struct qda_phy_page *)(gv + off_pages));
+	err = setup_mmap_pages(ctx, map_args, (struct qda_phy_page *)(gv + off_pages));
 	if (err)
 		goto out_put;
 
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index ec36ff3a3ed1..bf7e52b67f41 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -395,6 +395,23 @@ struct qda_init_create_args {
 	struct drm_gem_object *elf_obj;
 };
 
+/**
+ * struct qda_mem_map_args - Kernel-side arguments for mapping a buffer into the DSP
+ *
+ * Wraps the UAPI arguments so that a caller with no handle table, such as the
+ * legacy shim, can pass an already imported buffer.
+ */
+struct qda_mem_map_args {
+	/** @map: Mapping parameters; @map.vaddrout is filled in on success */
+	struct drm_qda_mem_map map;
+	/**
+	 * @obj: Buffer to map, in the session's context bank, or NULL if
+	 * @map.handle names it. Borrowed: the caller keeps its reference for
+	 * the length of the call.
+	 */
+	struct drm_gem_object *obj;
+};
+
 struct qda_fastrpc_invoke_ctx *qda_fastrpc_context_alloc(struct qda_dev *qdev);
 void qda_fastrpc_context_free(struct kref *ref);
 bool qda_fastrpc_claim_send_ref(struct qda_fastrpc_invoke_ctx *ctx);
diff --git a/drivers/accel/qda/qda_fastrpc_shim.c b/drivers/accel/qda/qda_fastrpc_shim.c
index 18f2c63437ae..832384325061 100644
--- a/drivers/accel/qda/qda_fastrpc_shim.c
+++ b/drivers/accel/qda/qda_fastrpc_shim.c
@@ -7,7 +7,9 @@
 #include <linux/fcntl.h>
 #include <linux/file.h>
 #include <linux/fs.h>
+#include <linux/list.h>
 #include <linux/miscdevice.h>
+#include <linux/mutex.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/slab.h>
@@ -19,9 +21,36 @@
 #include "qda_fastrpc.h"
 #include "qda_legacy_ops.h"
 
+/*
+ * Translates the legacy way of naming a mapping into the handle the driver
+ * issues. The core holds the buffer and remembers the address and length, so
+ * this carries no buffer reference of its own: it exists only because the
+ * legacy ioctls name a mapping by the address map returned, or by the fd,
+ * rather than by a handle.
+ *
+ * A half-built entry is never published: an entry appears on its list only
+ * once the DSP has made the mapping and a handle names it.
+ */
+struct qda_shim_mapping {
+	struct list_head node;
+	u64 key;
+	u64 vaddr;
+	u64 size;
+	u32 map_handle;
+};
+
 /* State of one open /dev/fastrpc-* file */
 struct qda_shim_file {
 	struct qda_session *session;
+	/* Protects @mmap_list and @mem_map_list */
+	struct mutex maps_lock;
+	/*
+	 * Two lists, since the two legacy unmap paths name a mapping
+	 * differently: MUNMAP only gets back the address map returned, while
+	 * MEM_UNMAP uses the fd as the identifier the DSP tracks it by.
+	 */
+	struct list_head mmap_list;
+	struct list_head mem_map_list;
 	/* Opened through the /dev/fastrpc-<dsp>-secure node */
 	bool secure_node;
 	/* Properties of the qda_shim_dev this file was opened on */
@@ -83,6 +112,88 @@ static struct drm_gem_object *shim_import_fd(struct qda_session *session, s32 fd
 	return obj;
 }
 
+/*
+ * Record a mapping the DSP has already made. The list is only a translation
+ * from the legacy (address, length) pair to the handle naming the mapping, so
+ * an entry is added only once that handle exists: nothing half-built is ever
+ * visible to a concurrent unmap.
+ */
+static int shim_mapping_add(struct qda_shim_file *sf, struct list_head *list, u64 key,
+			    u64 vaddr, u64 size, u32 map_handle)
+{
+	struct qda_shim_mapping *m, *new;
+
+	new = kzalloc_obj(*new);
+	if (!new)
+		return -ENOMEM;
+
+	new->key = key;
+	new->vaddr = vaddr;
+	new->size = size;
+	new->map_handle = map_handle;
+
+	guard(mutex)(&sf->maps_lock);
+
+	list_for_each_entry(m, list, node) {
+		if (m->key == key) {
+			kfree(new);
+			return -EEXIST;
+		}
+	}
+	list_add_tail(&new->node, list);
+
+	return 0;
+}
+
+/*
+ * Take a mapping off its list and return it. The caller owns it afterwards,
+ * and either frees it once the DSP has dropped the mapping or puts it back
+ * with shim_mapping_attach() if the DSP refused.
+ */
+static struct qda_shim_mapping *shim_mapping_detach(struct qda_shim_file *sf,
+						    struct list_head *list, u64 key, u64 vaddr)
+{
+	struct qda_shim_mapping *m;
+
+	guard(mutex)(&sf->maps_lock);
+
+	list_for_each_entry(m, list, node) {
+		if (m->key == key && m->vaddr == vaddr) {
+			list_del(&m->node);
+			return m;
+		}
+	}
+
+	return NULL;
+}
+
+static void shim_mapping_attach(struct qda_shim_file *sf, struct list_head *list,
+				struct qda_shim_mapping *m)
+{
+	guard(mutex)(&sf->maps_lock);
+	list_add_tail(&m->node, list);
+}
+
+/*
+ * Drop whatever the file still has recorded. The core unmaps the session's
+ * remaining mappings on the DSP and releases the buffers they hold, so this
+ * only frees the translation entries.
+ */
+static void shim_mappings_release(struct qda_shim_file *sf)
+{
+	struct qda_shim_mapping *m, *tmp;
+
+	list_for_each_entry_safe(m, tmp, &sf->mmap_list, node) {
+		list_del(&m->node);
+		kfree(m);
+	}
+
+	list_for_each_entry_safe(m, tmp, &sf->mem_map_list, node) {
+		list_del(&m->node);
+		kfree(m);
+	}
+}
+
 static int qda_shim_open(struct inode *inode, struct file *file)
 {
 	struct qda_shim_node *snode = container_of(file->private_data, struct qda_shim_node,
@@ -101,6 +212,9 @@ static int qda_shim_open(struct inode *inode, struct file *file)
 		return err;
 	}
 
+	mutex_init(&sf->maps_lock);
+	INIT_LIST_HEAD(&sf->mmap_list);
+	INIT_LIST_HEAD(&sf->mem_map_list);
 	sf->secure_node = snode->secure;
 	sf->secure_channel = snode->sdev->secure_channel;
 	sf->unsigned_support = snode->sdev->unsigned_support;
@@ -114,8 +228,10 @@ static int qda_shim_release(struct inode *inode, struct file *file)
 {
 	struct qda_shim_file *sf = file->private_data;
 
+	shim_mappings_release(sf);
 	qda_legacy_ops_table.release(sf->session);
 	qda_legacy_ops_table.session_destroy(sf->session);
+	mutex_destroy(&sf->maps_lock);
 	kfree(sf);
 
 	return 0;
@@ -198,6 +314,175 @@ static long qda_shim_init_create(struct qda_shim_file *sf, void __user *argp)
 	return err;
 }
 
+static long qda_shim_mmap(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_req_mmap args;
+	struct drm_gem_object *obj;
+	u32 map_handle;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	/*
+	 * A request that names no file descriptor asks for memory to be added
+	 * to the DSP's heap, so the buffer is allocated here rather than
+	 * supplied by the caller. The mapping keeps it alive afterwards.
+	 */
+	obj = shim_import_fd(sf->session, args.fd);
+	if (IS_ERR(obj))
+		return PTR_ERR(obj);
+	if (!obj) {
+		obj = qda_legacy_ops_table.alloc_obj(sf->session, args.size);
+		if (IS_ERR(obj))
+			return PTR_ERR(obj);
+	}
+
+	/* The mapping takes its own reference on the buffer */
+	err = qda_legacy_ops_table.mmap(sf->session, obj, args.vaddrin, args.size, args.flags,
+					&args.vaddrout, &map_handle);
+	drm_gem_object_put(obj);
+	if (err)
+		return err;
+
+	err = shim_mapping_add(sf, &sf->mmap_list, args.vaddrout, args.vaddrout, args.size,
+			       map_handle);
+	if (err)
+		goto err_unmap;
+
+	if (copy_to_user(argp, &args, sizeof(args))) {
+		struct qda_shim_mapping *m;
+
+		/*
+		 * The caller never learns the address, so the mapping would
+		 * be unreachable through the legacy ABI: take it down rather
+		 * than leave it until close.
+		 */
+		m = shim_mapping_detach(sf, &sf->mmap_list, args.vaddrout, args.vaddrout);
+		if (m) {
+			qda_legacy_ops_table.unmap(sf->session, m->map_handle);
+			kfree(m);
+		}
+		return -EFAULT;
+	}
+
+	return 0;
+
+err_unmap:
+	qda_legacy_ops_table.unmap(sf->session, map_handle);
+
+	return err;
+}
+
+static long qda_shim_munmap(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_req_munmap args;
+	struct qda_shim_mapping *m;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	m = shim_mapping_detach(sf, &sf->mmap_list, args.vaddrout, args.vaddrout);
+	if (!m)
+		return -ENOENT;
+
+	/* The recorded length is what the DSP is told, so it has to agree */
+	if (m->size != args.size) {
+		shim_mapping_attach(sf, &sf->mmap_list, m);
+		return -EINVAL;
+	}
+
+	err = qda_legacy_ops_table.unmap(sf->session, m->map_handle);
+	if (err) {
+		shim_mapping_attach(sf, &sf->mmap_list, m);
+		return err;
+	}
+
+	kfree(m);
+
+	return 0;
+}
+
+static long qda_shim_mem_map(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_mem_map args;
+	struct drm_gem_object *obj;
+	u32 map_handle;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	if (args.offset < 0)
+		return -EINVAL;
+
+	obj = shim_import_fd(sf->session, args.fd);
+	if (IS_ERR(obj))
+		return PTR_ERR(obj);
+	if (!obj)
+		return -EINVAL;
+
+	err = qda_legacy_ops_table.mem_map(sf->session, obj, args.flags, args.attrs, args.offset,
+					   args.vaddrin, args.length, args.fd, &args.vaddrout,
+					   &map_handle);
+	drm_gem_object_put(obj);
+	if (err)
+		return err;
+
+	/*
+	 * Keyed by fd, which is the identifier the DSP tracks the buffer by,
+	 * so the same fd cannot be mapped twice: the DSP could not tell the
+	 * two apart on unmap.
+	 */
+	err = shim_mapping_add(sf, &sf->mem_map_list, args.fd, args.vaddrout, args.length,
+			       map_handle);
+	if (err)
+		goto err_unmap;
+
+	if (copy_to_user(argp, &args, sizeof(args))) {
+		struct qda_shim_mapping *m;
+
+		m = shim_mapping_detach(sf, &sf->mem_map_list, args.fd, args.vaddrout);
+		if (m) {
+			qda_legacy_ops_table.unmap(sf->session, m->map_handle);
+			kfree(m);
+		}
+		return -EFAULT;
+	}
+
+	return 0;
+
+err_unmap:
+	qda_legacy_ops_table.unmap(sf->session, map_handle);
+
+	return err;
+}
+
+static long qda_shim_mem_unmap(struct qda_shim_file *sf, void __user *argp)
+{
+	struct fastrpc_mem_unmap args;
+	struct qda_shim_mapping *m;
+	int err;
+
+	if (copy_from_user(&args, argp, sizeof(args)))
+		return -EFAULT;
+
+	m = shim_mapping_detach(sf, &sf->mem_map_list, args.fd, args.vaddr);
+	if (!m)
+		return -ENOENT;
+
+	err = qda_legacy_ops_table.unmap(sf->session, m->map_handle);
+	if (err) {
+		shim_mapping_attach(sf, &sf->mem_map_list, m);
+		return err;
+	}
+
+	kfree(m);
+
+	return 0;
+}
+
 static long qda_shim_invoke(struct qda_shim_file *sf, void __user *argp)
 {
 	struct qda_legacy_invoke_arg *largs;
@@ -269,6 +554,14 @@ static long qda_shim_dispatch(struct qda_shim_file *sf, unsigned int cmd, void _
 		return qda_shim_alloc_dma_buf(sf, argp);
 	case FASTRPC_IOCTL_INIT_CREATE:
 		return qda_shim_init_create(sf, argp);
+	case FASTRPC_IOCTL_MMAP:
+		return qda_shim_mmap(sf, argp);
+	case FASTRPC_IOCTL_MUNMAP:
+		return qda_shim_munmap(sf, argp);
+	case FASTRPC_IOCTL_MEM_MAP:
+		return qda_shim_mem_map(sf, argp);
+	case FASTRPC_IOCTL_MEM_UNMAP:
+		return qda_shim_mem_unmap(sf, argp);
 	case FASTRPC_IOCTL_INVOKE:
 		return qda_shim_invoke(sf, argp);
 	default:
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index db646c2ebad8..4dbc05fbe980 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -223,26 +223,57 @@ int qda_release_dsp_process(struct qda_session *session)
  */
 int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
-	struct qda_session *session = file_priv->driver_priv;
 	struct drm_qda_mem_map *map_req = data;
-	struct drm_gem_object *map_obj = NULL;
-	u32 type;
+	struct qda_mem_map_args args = {
+		.map = *map_req,
+	};
 	int err;
 
 	/* Output only; the unmap ioctl takes the handle this returns */
 	if (map_req->map_handle)
 		return -EINVAL;
 
-	switch (map_req->request) {
-	case QDA_REQUEST_MMAP:
+	if (map_req->request == QDA_REQUEST_MMAP &&
+	    (map_req->attrs || map_req->offset || map_req->dsp_handle)) {
 		/*
 		 * A plain mapping has no region attributes, offset or
 		 * DSP-side identifier, so a caller that set them asked for
 		 * something this request does not do.
 		 */
-		if (map_req->attrs || map_req->offset || map_req->dsp_handle)
-			return -EINVAL;
+		return -EINVAL;
+	}
+
+	err = qda_session_mem_map(file_priv->driver_priv, &args);
+	if (err)
+		return err;
+
+	map_req->vaddrout = args.map.vaddrout;
+	map_req->map_handle = args.map.map_handle;
+
+	return 0;
+}
+
+/**
+ * qda_session_mem_map() - Map a buffer into the DSP's address space
+ * @session: Session to map for
+ * @args: Mapping parameters; @args->map.vaddrout and @args->map.map_handle
+ *        are filled in on success
+ *
+ * Records the mapping so the unmap can name it by handle, and so the buffer
+ * stays referenced for as long as the DSP has it mapped. Callers with no
+ * handle table, such as the legacy shim, supply @args->obj instead of naming
+ * the buffer by handle.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_mem_map(struct qda_session *session, struct qda_mem_map_args *args)
+{
+	struct drm_gem_object *map_obj = NULL;
+	u32 type;
+	int err;
 
+	switch (args->map.request) {
+	case QDA_REQUEST_MMAP:
 		type = QDA_FASTRPC_RMID_INIT_MMAP;
 		break;
 	case QDA_REQUEST_MEM_MAP:
@@ -252,7 +283,7 @@ int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_pri
 		return -EINVAL;
 	}
 
-	err = qda_fastrpc_invoke_obj(type, data, session, &map_obj);
+	err = qda_fastrpc_invoke_obj(type, args, session, &map_obj);
 	if (err)
 		return err;
 
@@ -260,13 +291,12 @@ int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_pri
 		return -EINVAL;
 
 	/*
-	 * Record the mapping now that the DSP has made it, so that the unmap
-	 * can name it by handle and the buffer it maps stays referenced for as
-	 * long as the DSP has it. qda_fastrpc_invoke() resolved the buffer and
-	 * left it in @map_obj for exactly this.
+	 * The request resolved the buffer and left it in @map_obj for exactly
+	 * this: the mapping takes its own reference, so the buffer outlives
+	 * the handle or fd it was named by.
 	 */
-	err = qda_session_mapping_add(session, map_obj, map_req->request, map_req->dsp_handle,
-				      map_req->vaddrout, map_req->size, &map_req->map_handle);
+	err = qda_session_mapping_add(session, map_obj, args->map.request, args->map.dsp_handle,
+				      args->map.vaddrout, args->map.size, &args->map.map_handle);
 	if (err) {
 		/*
 		 * The mapping cannot be named, so it would be unreachable:
@@ -274,10 +304,10 @@ int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_pri
 		 * mapping nothing can remove.
 		 */
 		struct qda_mapping orphan = {
-			.request = map_req->request,
-			.dsp_handle = map_req->dsp_handle,
-			.vaddr = map_req->vaddrout,
-			.size = map_req->size,
+			.request = args->map.request,
+			.dsp_handle = args->map.dsp_handle,
+			.vaddr = args->map.vaddrout,
+			.size = args->map.size,
 		};
 
 		qda_session_unmap(session, &orphan);
@@ -322,15 +352,32 @@ int qda_session_unmap(struct qda_session *session, struct qda_mapping *mapping)
  */
 int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
-	struct qda_session *session = file_priv->driver_priv;
 	struct drm_qda_mem_unmap *unmap_req = data;
-	struct qda_mapping *mapping;
-	int err;
 
 	if (unmap_req->pad)
 		return -EINVAL;
 
-	mapping = qda_session_mapping_take(session, unmap_req->map_handle);
+	return qda_session_mem_unmap(file_priv->driver_priv, unmap_req->map_handle);
+}
+
+/**
+ * qda_session_mem_unmap() - Remove a mapping, naming it by handle
+ * @session: Session the mapping belongs to
+ * @map_handle: Handle the map call returned
+ *
+ * The mapping leaves the session's table before the DSP is asked, so a second
+ * unmap of the same handle finds nothing rather than racing the first, and the
+ * buffer is released only once the DSP has confirmed it is done with it. A
+ * mapping the DSP refuses to drop stays recorded so the unmap can be retried.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_session_mem_unmap(struct qda_session *session, u32 map_handle)
+{
+	struct qda_mapping *mapping;
+	int err;
+
+	mapping = qda_session_mapping_take(session, map_handle);
 	if (!mapping)
 		return -ENOENT;
 
@@ -340,8 +387,7 @@ int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_p
 		 * The DSP still has the mapping, so put it back for the unmap
 		 * to be retried, rather than dropping the buffer it holds.
 		 */
-		if (xa_err(xa_store(&session->mappings, unmap_req->map_handle,
-				    mapping, GFP_KERNEL)))
+		if (xa_err(xa_store(&session->mappings, map_handle, mapping, GFP_KERNEL)))
 			qda_session_mapping_free(mapping);
 
 		return err;
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index 2efd8860dd4c..6773d79e33eb 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -9,6 +9,7 @@
 #include "qda_drv.h"
 
 struct qda_init_create_args;
+struct qda_mem_map_args;
 
 int qda_ioctl_query(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_gem_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
@@ -18,6 +19,8 @@ int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *f
 int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
+int qda_session_mem_map(struct qda_session *session, struct qda_mem_map_args *args);
+int qda_session_mem_unmap(struct qda_session *session, u32 map_handle);
 int qda_session_unmap(struct qda_session *session, struct qda_mapping *mapping);
 
 #endif /* __QDA_IOCTL_H__ */
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 0fb52c48e72b..94348d0c7abf 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -79,6 +79,79 @@ static int legacy_release(struct qda_session *session)
 	return qda_release_dsp_process(session);
 }
 
+static int legacy_mmap(struct qda_session *session, struct drm_gem_object *obj,
+		       u64 vaddrin, u64 size, u32 flags, u64 *vaddrout, u32 *map_handle)
+{
+	struct qda_mem_map_args args = {
+		.map = {
+			.request = QDA_REQUEST_MMAP,
+			.flags = flags,
+			.vaddrin = vaddrin,
+			.size = size,
+		},
+		.obj = obj,
+	};
+	int err;
+
+	err = qda_session_mem_map(session, &args);
+	if (err)
+		return err;
+
+	*vaddrout = args.map.vaddrout;
+	*map_handle = args.map.map_handle;
+
+	return 0;
+}
+
+static int legacy_mem_map(struct qda_session *session, struct drm_gem_object *obj, u32 flags,
+			  u32 attrs, u64 offset, u64 vaddrin, u64 size, s32 dsp_handle,
+			  u64 *vaddrout, u32 *map_handle)
+{
+	struct qda_mem_map_args args = {
+		.map = {
+			.request = QDA_REQUEST_MEM_MAP,
+			.flags = flags,
+			.attrs = attrs,
+			.offset = offset,
+			.dsp_handle = dsp_handle,
+			.vaddrin = vaddrin,
+			.size = size,
+		},
+		.obj = obj,
+	};
+	int err;
+
+	err = qda_session_mem_map(session, &args);
+	if (err)
+		return err;
+
+	*vaddrout = args.map.vaddrout;
+	*map_handle = args.map.map_handle;
+
+	return 0;
+}
+
+/*
+ * The mapping holds the buffer itself, so the shim only has to name it: the
+ * address and length the DSP is told come from what the driver recorded.
+ */
+static int legacy_unmap(struct qda_session *session, u32 map_handle)
+{
+	return qda_session_mem_unmap(session, map_handle);
+}
+
+/*
+ * Allocate a buffer for a legacy request that names none of its own, such as
+ * a map request that asks the kernel to grow the DSP's heap. The caller owns
+ * the returned reference.
+ */
+static struct drm_gem_object *legacy_alloc_obj(struct qda_session *session, u64 size)
+{
+	struct qda_dev *qdev = session->qda_dev;
+
+	return qda_gem_create_object(&qdev->drm_dev, qdev->iommu_mgr, size, session);
+}
+
 /*
  * As the GEM_CREATE ioctl, but exporting a DMA-BUF rather than installing a
  * handle: a session the shim created has no DRM file to hold handles, and the
@@ -124,6 +197,10 @@ const struct qda_legacy_ops qda_legacy_ops_table = {
 	.session_destroy = legacy_session_destroy,
 	.init_create = legacy_init_create,
 	.release = legacy_release,
+	.mmap = legacy_mmap,
+	.mem_map = legacy_mem_map,
+	.unmap = legacy_unmap,
+	.alloc_obj = legacy_alloc_obj,
 	.alloc_dmabuf = legacy_alloc_dmabuf,
 	.import_dmabuf = legacy_import_dmabuf,
 	.invoke = legacy_invoke,
diff --git a/drivers/accel/qda/qda_legacy_ops.h b/drivers/accel/qda/qda_legacy_ops.h
index 05bd1f806c9a..288623b21ad7 100644
--- a/drivers/accel/qda/qda_legacy_ops.h
+++ b/drivers/accel/qda/qda_legacy_ops.h
@@ -35,6 +35,29 @@ struct qda_legacy_ops {
 			   u32 filelen, u32 attrs, u32 siglen);
 	/** @release: Release the session's DSP process, if it has one */
 	int (*release)(struct qda_session *session);
+	/**
+	 * @mmap: Map a buffer into the DSP's address space. Returns the
+	 * address the DSP mapped it at and the handle naming the mapping,
+	 * which @unmap takes.
+	 */
+	int (*mmap)(struct qda_session *session, struct drm_gem_object *obj, u64 vaddrin,
+		    u64 size, u32 flags, u64 *vaddrout, u32 *map_handle);
+	/** @mem_map: As @mmap, for a region of a buffer with explicit SMMU attributes */
+	int (*mem_map)(struct qda_session *session, struct drm_gem_object *obj, u32 flags,
+		       u32 attrs, u64 offset, u64 vaddrin, u64 size, s32 dsp_handle,
+		       u64 *vaddrout, u32 *map_handle);
+	/**
+	 * @unmap: Remove a mapping made by @mmap or @mem_map, naming it by
+	 * the handle that call returned. The driver recorded the address and
+	 * length itself, so neither has to be supplied again.
+	 */
+	int (*unmap)(struct qda_session *session, u32 map_handle);
+	/**
+	 * @alloc_obj: Allocate a buffer the caller keeps to itself, for a
+	 * legacy request that names no file descriptor. The caller owns the
+	 * returned reference.
+	 */
+	struct drm_gem_object *(*alloc_obj)(struct qda_session *session, u64 size);
 	/** @alloc_dmabuf: Allocate a buffer and export it as a DMA-BUF */
 	struct dma_buf *(*alloc_dmabuf)(struct qda_session *session, u64 size);
 	/** @import_dmabuf: Map a DMA-BUF into a session's context bank */

-- 
2.34.1

