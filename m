Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3A6606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LXps5r67;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NGCrPwt8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46D9E10E976;
	Mon, 28 Dec 2026 05:39:07 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82E3C10E976
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:56 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3pLvu3817598
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 avptwctAV7o/W3aJmojb5a8HWSr2wFWKWsgVtWE6hY8=; b=LXps5r67n4Ae6q/i
 MWaMXFS/VUk6fbs8swRb/hHfBI4ze0lrnMlZgmmb0x8IqCp143UKzogTGhQOSFRP
 XYCr3Ksy9r38q+23M0E1p1f9Zwx0F+TdsXlRtgYLNzZS/rapH4Bbj6/0j4sxYWx1
 NN82UEK2SYF19mjNl87VPJZ0JI/2SMTY1M4H5m/L8PcGuk7eNzTIDyP1j71zrlGD
 PYvnp53Eb8pDueuhrSlZ1pBuO3shozF+6Gv9+HoRyL/whCKS65qUlRZWm4DAPJpL
 Bagp07ACNIP/EOO3eEL0SFBAuozrFWQi+H0BmGeqF1gf69F/JuqyNArvZ5IsTlhk
 l049QA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym1vp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:38:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bb9ad93808so4909244a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436334; x=1799041134;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=avptwctAV7o/W3aJmojb5a8HWSr2wFWKWsgVtWE6hY8=;
 b=NGCrPwt8QWzQxCTZwuRUSQ+XeCxYJSB3Ml1cLtgqu4TJ9sYwnLsDeVsbi0Gla0haKy
 eAIpdps1IBZG2lZjD6BbkRlUtbkTPbJQiwKvt8EZhV11qvIsc8Xx8rxIFrdW60IcfNQe
 3xutL2howMLoQFrYcFRczewyVN3a3kYXTq+hNqhRcF/nX2peoF5CQ6+3hoWGTSlpQ1aY
 7PZHHqhl8z6abEG4KFdAh+e1SdcXjvngUqUhBmTGlpm/1IaP/qe6on2mne1crMAuqGgn
 EF7jAFCoH0IDhK3o+KIbyNhxFyvbuPUhw7Lx2pVvuLSNUmWmUlTZL5ucnSKgK3W5uwR6
 dixA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436334; x=1799041134;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=avptwctAV7o/W3aJmojb5a8HWSr2wFWKWsgVtWE6hY8=;
 b=Q27cAVeObr3cVl2L01d+EXqPGXdij3DoLhpEQaWio8jowLvanPYO32WOXwPyJ5t7Zc
 /28ZAueEvtEVuXzaVUdC7dvCzs0O0yVQmou3nPBCenF77avTlOaXf5izzd6P33M0CXHv
 ClVJH2dHbEqpTnwrc8EzNLeVLwA1jnL2mgvEl/SU6dQ8NJ/Td23HnD2fk+VdSHOJf/pL
 zufs6fJjgfVkWxbc5ZXQEVl6nEKiwuz8F+RpwOdJt3+wKG2wOyAuATjCsgTNpO+MzMIZ
 lwEaA4sxotTzn49r4V08vSvFjUBHoyWd91iN323xnkjuljXEkH1G4TljoHHwu3knRnHU
 +T5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF8EXNRDdJNFFj0/4uk//YU20+1M7Ixmy5R5fVqTVtGMPHiPKfqilpj3MZ5wyw2yKR6G1/8iIrkjX4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZ1Tc/xSft2jsBuVG2wk5fYteMfPpvhxJQ7KF8CdnU9qxmJZIS
 W4scGokSFCzqsPfhe4nGy0O46hA9QF1hCz54Mz8DLuJZlNYKxNkf4KcUekrwHOs+YbaLCRZJN0U
 fOVhekM1RDUjFCfj0emAB3VCnW7EZMsOjyCjg8BkMRhMqd7FQfkxQhgHJQZKs7DIuPzLNBCg=
X-Gm-Gg: AZFdTZd4WL1uOJlAjlSAX6ll8xsJc2JibT3oKIEo6FLssqJjKH39A9+L1ZtnNH1ims3
 o9sJqm/E2F1e/QTHwYenYJy5blRH+jk0f17l/VYPNv8Z04WmkA9XOvu6SQsiwVKn3h0jBWHAK4I
 b54Q00ZFDcvDanlK/VFDaD9cx59v3svjAN1rAtxXDbpY30GRGCBIBK2hfRqexcc8RS7KmWE8TBr
 2C60717JR9i4PEMSt9Clcjsa+o6RBYrHV+SmkhDvceEsHKqJJhHs+5OoCBsIF+YCKCqGzpB50ys
 aaAUBJlH1aPc6gEnbXMBw4e8iWb+W8Wy6mCAmgbvmv37uQdbVB8j22sgKB/nM+MF7TPGHZTaEWd
 q11H4GFylg1Z9NJ2OES/Os9nzxzv3tJHDlA51YjTfgFA9hdpHgfx0pfygjWdkYTPYz3CAgbzZkx
 Fu4sI5OZh96eJwc7E=
X-Received: by 2002:a17:90b:164c:b0:3b0:9310:b255 with SMTP id
 98e67ed59e1d1-3bbbb7d39d3mr10167805a91.36.1798436333679; 
 Sun, 27 Dec 2026 21:38:53 -0800 (PST)
X-Received: by 2002:a17:90b:164c:b0:3b0:9310:b255 with SMTP id
 98e67ed59e1d1-3bbbb7d39d3mr10167775a91.36.1798436333097; 
 Sun, 27 Dec 2026 21:38:53 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.38.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:38:52 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:04:51 +0530
Subject: [PATCH v5 20/26] accel/qda: Add remote attach to root and sensors
 protection domains
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qda-v2-v5-20-dedb074068b7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=14857;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=Uo52w+V901geiWnrybbH6GahL1Ve1y8PRgNM8qqz7wE=;
 b=IJMtireITwlRUPbdEfXzIXPe7uk3QfDfQ4RDdG0KpsW85q+q1iMKcl7U11U7VzwEI6m1MFw1L
 FWaxmBQseJRDKuFYB3h5+Noxnt+MAzHr+HzLZlRybxDU8xsN9bn8Ojz
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX2OugLm8P2mv3
 gAYSjpaFnELuVQFK2a1OckRerJyfcGmVGL/rvetVs2fEIO/Sz4mPSgj7R1o1d6ca0ttJnbPjOjc
 2NMgS4veeYJ9FllyEpKI14E2S4is8sI=
X-Proofpoint-ORIG-GUID: eXapnhEUUVPMYIgFZQXYvcrsxa3HrCQW
X-Proofpoint-GUID: eXapnhEUUVPMYIgFZQXYvcrsxa3HrCQW
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b31f5ef cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=lY3YRLPO6LNncdeIIKUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMSBTYWx0ZWRfX+ttWaKPGZUgs
 c9e08PWifrA5F//9Apn51RENtRwLydYi6nGfAH8Oa4/5UmCxrvW9VEbL07i3VKNqXlgqUZm/dc+
 L+ciqOsjJP2WW7d4gFWwlt5ov8EcKHz9GL9DdsALnwVcU92OI5LsjfeTDe70EY+8JHk1lqDPI4W
 UyPOcj/nxAabs15wDJseDxU0BhcyqV4Pn3yP+YXhX5+VfH9+zTigtJLY5uQCAXNpSHKaJL+d2lV
 Vs0j2N+9D72p+2TW2tPo6yDz5/tKye+Vuf3tyStNv12NkRuvIyPPscUq4FF4QXtbcljiq+8NucE
 F+QH+VuF0/Wl5fBgYREF9OFBCo4uzru/caNjzLpCrD4iRd+6ooKsQsN2/L6ep3PKkzZ8e/U8lv6
 qBxhievRbngFsSzM+hi49AuuXLXcLmXwvlQ4maP5oxFVsvEFBkADPlkBO+xil5+NV5mlm6qJoMA
 FJQQ/Deu5+hkmxObZmA==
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

Some daemons need to reach a protection domain that already exists on
the DSP, rather than create a new user process with
DRM_IOCTL_QDA_REMOTE_SESSION_CREATE. Add an ioctl that attaches the
calling session to one, directing every later request on that session
at the attached domain.

Root and Sensors PD attach send the same message to the DSP, which
tells them apart by the domain the request is directed at. The session
only switches domain once the DSP has accepted the attach, and attaching
is refused once a process has been created on the session.

Attaching requires CAP_SYS_ADMIN.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/accel/qda/qda_drv.c        | 17 ++++----
 drivers/accel/qda/qda_drv.h        |  7 ++++
 drivers/accel/qda/qda_fastrpc.c    | 13 ++++--
 drivers/accel/qda/qda_fastrpc.h    |  2 +
 drivers/accel/qda/qda_ioctl.c      | 83 +++++++++++++++++++++++++++++++++++++-
 drivers/accel/qda/qda_ioctl.h      |  1 +
 drivers/accel/qda/qda_legacy_ops.c |  4 +-
 include/uapi/drm/qda_accel.h       | 34 ++++++++++++++++
 8 files changed, 145 insertions(+), 16 deletions(-)

diff --git a/drivers/accel/qda/qda_drv.c b/drivers/accel/qda/qda_drv.c
index eb8cca523284..a26a63bcbf12 100644
--- a/drivers/accel/qda/qda_drv.c
+++ b/drivers/accel/qda/qda_drv.c
@@ -216,15 +216,15 @@ static void qda_postclose(struct drm_device *dev, struct drm_file *file)
 	 * memory that has been freed. What the session still holds is released
 	 * with it, by qda_session_mappings_destroy().
 	 *
-	 * Only a session that created a process has one to release. The
-	 * release is attempted whether or not the device is still plugged:
-	 * the init memory is the process heap, which the DSP uses for as long
-	 * as the process exists, so it must not be dropped while the DSP may
-	 * still be writing into it. If the transport is gone the request
-	 * fails, which is the one case where the DSP is known not to be using
-	 * it any more.
+	 * Only a session that created a process or attached to a DSP-resident
+	 * domain has something to release. The release is attempted whether or
+	 * not the device is still plugged: the init memory is the process
+	 * heap, which the DSP uses for as long as the process exists, so it
+	 * must not be dropped while the DSP may still be writing into it. If
+	 * the transport is gone the request fails, which is the one case where
+	 * the DSP is known not to be using it any more.
 	 */
-	if (READ_ONCE(session->init_mem_gem_obj))
+	if (qda_session_needs_release(session))
 		qda_release_dsp_process(session);
 
 	qda_session_put(session);
@@ -240,6 +240,7 @@ static const struct drm_ioctl_desc qda_ioctls[] = {
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_CREATE, qda_ioctl_init_create, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MMAP, qda_ioctl_mmap, 0),
 	DRM_IOCTL_DEF_DRV(QDA_REMOTE_MUNMAP, qda_ioctl_munmap, 0),
+	DRM_IOCTL_DEF_DRV(QDA_REMOTE_SESSION_ATTACH, qda_ioctl_attach, 0),
 };
 
 static const struct drm_driver qda_drm_driver = {
diff --git a/drivers/accel/qda/qda_drv.h b/drivers/accel/qda/qda_drv.h
index 9bf8affc3081..46e21780e098 100644
--- a/drivers/accel/qda/qda_drv.h
+++ b/drivers/accel/qda/qda_drv.h
@@ -101,6 +101,12 @@ struct qda_session {
 	int remote_session_id;
 	/** @pd: Protection domain this session's requests are directed at */
 	int pd;
+	/**
+	 * @attached: Set once the DSP has accepted an attach to one of its
+	 * own domains. Such a session has no init memory, so this is what
+	 * tells the close path it still has something to release.
+	 */
+	bool attached;
 	/**
 	 * @init_mem_gem_obj: Memory the DSP loaded this session's process
 	 * into, held for as long as the process runs. Swapped with xchg(), as
@@ -207,6 +213,7 @@ void qda_session_put(struct qda_session *session);
 
 /* DSP process management */
 int qda_release_dsp_process(struct qda_session *session);
+bool qda_session_needs_release(struct qda_session *session);
 
 /* DSP address space mappings */
 int qda_session_mapping_add(struct qda_session *session, struct drm_gem_object *obj,
diff --git a/drivers/accel/qda/qda_fastrpc.c b/drivers/accel/qda/qda_fastrpc.c
index 2c83904ed29a..239f2b978dfc 100644
--- a/drivers/accel/qda/qda_fastrpc.c
+++ b/drivers/accel/qda/qda_fastrpc.c
@@ -995,15 +995,15 @@ static int qda_fastrpc_use_elf_obj(struct qda_fastrpc_invoke_ctx *ctx,
 }
 
 /*
- * INIT_RELEASE packed layout:
+ * INIT_RELEASE and INIT_ATTACH packed layout:
  *   [0] remote_session_id	sizeof(int)	IN
  */
-static int qda_fastrpc_prepare_args_release_process(struct qda_fastrpc_invoke_ctx *ctx)
+static int qda_fastrpc_prepare_args_session(struct qda_fastrpc_invoke_ctx *ctx, u32 rmid)
 {
 	struct qda_gem_obj *kernel_gem;
 	int err;
 
-	ctx->sc = QDA_FASTRPC_SCALARS(QDA_FASTRPC_RMID_INIT_RELEASE, 1, 0);
+	ctx->sc = QDA_FASTRPC_SCALARS(rmid, 1, 0);
 	ctx->handle = QDA_FASTRPC_INIT_HANDLE;
 
 	err = alloc_kernel_args(ctx, 1);
@@ -1428,7 +1428,12 @@ int qda_fastrpc_prepare_args(struct qda_fastrpc_invoke_ctx *ctx,
 	switch (ctx->type) {
 	case QDA_FASTRPC_RMID_INIT_RELEASE:
 		ctx->is_teardown = true;
-		err = qda_fastrpc_prepare_args_release_process(ctx);
+		err = qda_fastrpc_prepare_args_session(ctx, QDA_FASTRPC_RMID_INIT_RELEASE);
+		break;
+	case QDA_FASTRPC_RMID_INIT_ATTACH:
+		/* The DSP tells the domains apart by the one the request is directed at */
+		ctx->pd = *(int *)argp;
+		err = qda_fastrpc_prepare_args_session(ctx, QDA_FASTRPC_RMID_INIT_ATTACH);
 		break;
 	case QDA_FASTRPC_RMID_INIT_CREATE:
 		/* The new process is in the user PD, and so is the request creating it */
diff --git a/drivers/accel/qda/qda_fastrpc.h b/drivers/accel/qda/qda_fastrpc.h
index bf7e52b67f41..d404d0b182a3 100644
--- a/drivers/accel/qda/qda_fastrpc.h
+++ b/drivers/accel/qda/qda_fastrpc.h
@@ -44,6 +44,7 @@ struct qda_session;
 #define QDA_FASTRPC_MAX_CRCLIST		64	/* CRC list entries */
 
 /* Methods of the initialisation handle */
+#define QDA_FASTRPC_RMID_INIT_ATTACH		0
 #define QDA_FASTRPC_RMID_INIT_RELEASE		1
 #define QDA_FASTRPC_RMID_INIT_MMAP		4
 #define QDA_FASTRPC_RMID_INIT_MUNMAP		5
@@ -63,6 +64,7 @@ struct qda_session;
 /* Protection domains a request can be directed at */
 #define QDA_ROOT_PD			0
 #define QDA_USER_PD			1
+#define QDA_SENSORS_PD			2
 
 /*
  * How long a teardown request waits for the DSP. Such a request cannot give
diff --git a/drivers/accel/qda/qda_ioctl.c b/drivers/accel/qda/qda_ioctl.c
index 4dbc05fbe980..84af8ae0e7be 100644
--- a/drivers/accel/qda/qda_ioctl.c
+++ b/drivers/accel/qda/qda_ioctl.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 // Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+#include <linux/capability.h>
 #include <linux/string.h>
 #include <drm/drm_device.h>
 #include <drm/drm_file.h>
@@ -135,6 +136,15 @@ static int qda_fastrpc_invoke_obj(u32 type, void *data, struct qda_session *sess
 		qda_session_set_init_mem(session, ctx->init_mem_gem_obj);
 		if (!err)
 			WRITE_ONCE(session->pd, QDA_USER_PD);
+	} else if (!err && type == QDA_FASTRPC_RMID_INIT_ATTACH) {
+		/*
+		 * The session only moves to the attached domain once the DSP
+		 * has accepted it; a failed attach leaves it where it was.
+		 * @attached is published after @pd so that anything seeing the
+		 * flag also sees the domain it belongs to.
+		 */
+		WRITE_ONCE(session->pd, ctx->pd);
+		smp_store_release(&session->attached, true);
 	}
 
 	if (!err && map_obj && ctx->map_obj) {
@@ -180,7 +190,7 @@ int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *f
 		.init = *(struct drm_qda_init_create *)data,
 	};
 
-	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, &create, file_priv->driver_priv);
+	return qda_session_init_create(file_priv->driver_priv, &create);
 }
 
 /**
@@ -192,10 +202,19 @@ int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *f
  * For sessions with no handle table to name the ELF buffer by, such as those
  * of the legacy shim.
  *
- * Return: 0 on success, negative error code on failure
+ * Return: 0 on success, -EBUSY if the session has attached to a DSP-resident
+ * domain, negative error code on failure
  */
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create)
 {
+	/*
+	 * A session reaches exactly one protection domain, so an attached one
+	 * cannot also own a process; the attach would be left in place on the
+	 * DSP with nothing on this side tracking it.
+	 */
+	if (smp_load_acquire(&session->attached))
+		return -EBUSY;
+
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_CREATE, create, session);
 }
 
@@ -210,6 +229,66 @@ int qda_release_dsp_process(struct qda_session *session)
 	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_RELEASE, NULL, session);
 }
 
+/**
+ * qda_session_needs_release() - Does this session still hold DSP-side state?
+ * @session: Session being closed
+ *
+ * True for a session that created a process, and for one that attached to a
+ * DSP-resident domain: an attach has no init memory of its own, so the two
+ * cases have to be asked about separately.
+ *
+ * Return: true if qda_release_dsp_process() must be issued
+ */
+bool qda_session_needs_release(struct qda_session *session)
+{
+	return READ_ONCE(session->init_mem_gem_obj) || smp_load_acquire(&session->attached);
+}
+
+/**
+ * qda_ioctl_attach() - Attach to a DSP-resident protection domain
+ * @dev: DRM device structure
+ * @data: User-space data (struct drm_qda_remote_attach)
+ * @file_priv: DRM file private data
+ *
+ * The domains this attaches to are shared by every client of the DSP rather
+ * than created for the caller, so attaching requires CAP_SYS_ADMIN.
+ *
+ * Return: 0 on success, negative error code on failure
+ */
+int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv)
+{
+	struct drm_qda_remote_attach *args = data;
+	struct qda_session *session = file_priv->driver_priv;
+	int pd;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	switch (args->pd_type) {
+	case QDA_ATTACH_ROOT_PD:
+		pd = QDA_ROOT_PD;
+		break;
+	case QDA_ATTACH_SENSORS_PD:
+		pd = QDA_SENSORS_PD;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	/*
+	 * Root and Sensors are unnamed domains, so a caller that supplied a
+	 * name asked for something this attach does not do.
+	 */
+	if (args->namelen || !mem_is_zero(args->name, sizeof(args->name)))
+		return -EINVAL;
+
+	/* A session reaches one domain, so it may neither own a process nor attach twice */
+	if (qda_session_needs_release(session))
+		return -EBUSY;
+
+	return qda_fastrpc_invoke(QDA_FASTRPC_RMID_INIT_ATTACH, &pd, session);
+}
+
 /**
  * qda_ioctl_mmap() - Map a buffer into the DSP's address space
  * @dev: DRM device structure
diff --git a/drivers/accel/qda/qda_ioctl.h b/drivers/accel/qda/qda_ioctl.h
index 6773d79e33eb..a723243c6f6e 100644
--- a/drivers/accel/qda/qda_ioctl.h
+++ b/drivers/accel/qda/qda_ioctl.h
@@ -18,6 +18,7 @@ int qda_ioctl_invoke(struct drm_device *dev, void *data, struct drm_file *file_p
 int qda_ioctl_init_create(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_mmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_ioctl_munmap(struct drm_device *dev, void *data, struct drm_file *file_priv);
+int qda_ioctl_attach(struct drm_device *dev, void *data, struct drm_file *file_priv);
 int qda_session_init_create(struct qda_session *session, struct qda_init_create_args *create);
 int qda_session_mem_map(struct qda_session *session, struct qda_mem_map_args *args);
 int qda_session_mem_unmap(struct qda_session *session, u32 map_handle);
diff --git a/drivers/accel/qda/qda_legacy_ops.c b/drivers/accel/qda/qda_legacy_ops.c
index 94348d0c7abf..1727d7df4dcd 100644
--- a/drivers/accel/qda/qda_legacy_ops.c
+++ b/drivers/accel/qda/qda_legacy_ops.c
@@ -72,8 +72,8 @@ static int legacy_init_create(struct qda_session *session, struct drm_gem_object
  */
 static int legacy_release(struct qda_session *session)
 {
-	/* Only a session that created a process has one to release */
-	if (!READ_ONCE(session->init_mem_gem_obj))
+	/* Only a created process or an accepted attach leaves anything to release */
+	if (!qda_session_needs_release(session))
 		return 0;
 
 	return qda_release_dsp_process(session);
diff --git a/include/uapi/drm/qda_accel.h b/include/uapi/drm/qda_accel.h
index 8b48bf9a3ea2..31a642689852 100644
--- a/include/uapi/drm/qda_accel.h
+++ b/include/uapi/drm/qda_accel.h
@@ -19,6 +19,7 @@ extern "C" {
 #define DRM_QDA_REMOTE_SESSION_CREATE	0x04
 #define DRM_QDA_REMOTE_MMAP		0x05
 #define DRM_QDA_REMOTE_MUNMAP		0x06
+#define DRM_QDA_REMOTE_SESSION_ATTACH	0x07
 
 #define DRM_IOCTL_QDA_QUERY		DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_QUERY, \
 					 struct drm_qda_query)
@@ -35,6 +36,9 @@ extern "C" {
 					 struct drm_qda_mem_map)
 #define DRM_IOCTL_QDA_REMOTE_MUNMAP	DRM_IOWR(DRM_COMMAND_BASE + DRM_QDA_REMOTE_MUNMAP, \
 					 struct drm_qda_mem_unmap)
+#define DRM_IOCTL_QDA_REMOTE_SESSION_ATTACH					\
+	DRM_IOW(DRM_COMMAND_BASE + DRM_QDA_REMOTE_SESSION_ATTACH,		\
+		struct drm_qda_remote_attach)
 
 /* Request types for drm_qda_mem_map.request */
 #define QDA_REQUEST_MMAP	1	/* Map a whole buffer */
@@ -244,6 +248,36 @@ struct drm_qda_mem_unmap {
 	__u32 pad;
 };
 
+/* Protection domains for drm_qda_remote_attach.pd_type */
+#define QDA_ATTACH_ROOT_PD	1
+#define QDA_ATTACH_SENSORS_PD	2
+#define QDA_ATTACH_AUDIO_PD	3
+
+/**
+ * struct drm_qda_remote_attach - Parameters for attaching to a DSP protection domain
+ * @pd_type: QDA_ATTACH_ROOT_PD, QDA_ATTACH_SENSORS_PD or QDA_ATTACH_AUDIO_PD
+ * @namelen: Length of @name including the NUL, or 0 if the domain is unnamed
+ * @name: Name of the domain to attach to (QDA_ATTACH_AUDIO_PD)
+ *
+ * Binds this file to a protection domain that already exists on the DSP,
+ * instead of creating one with DRM_IOCTL_QDA_REMOTE_SESSION_CREATE. Every
+ * later request on the file is directed at it. Fails with EBUSY if a process
+ * has already been created on the file.
+ *
+ * Root and Sensors domains are unnamed, so @namelen must be 0 and @name must
+ * be all zero for those. @name is only read when the domain being attached to
+ * is named, which the driver rejects with -EINVAL otherwise, so that a field
+ * a later kernel gives a meaning to cannot already carry a value an older
+ * caller left in it.
+ *
+ * Requires CAP_SYS_ADMIN.
+ */
+struct drm_qda_remote_attach {
+	__u32 pd_type;
+	__u32 namelen;
+	__u8 name[64];
+};
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.34.1

