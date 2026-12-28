Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59164606A691
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 05:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8cXnwEd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jT3R5Wvm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD40410E5F8;
	Mon, 28 Dec 2026 05:35:37 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C1C010E5F8
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:35:26 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BS3p4AF106395
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:35:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=C4opZyDgwTuhicSzWS/ctG
 dkDJBV0RQR3wlmFnyJu7g=; b=T8cXnwEdS2LADolSaQYmAD0OrT7vQdJKq5UAOe
 cumWjRMWf3i9+GL0sAfUT+jt4HbZmHOFXUTuJrMT/qLHgBdllcdioqm+9dFDdKBG
 oqA/5nZ5D4pj0ex3knUZlHntr2qSVARIMrDRxsIEE9HXnUY4oP3B5t3VM/JDVw8/
 eRo4jJNvBBMtLdveJxDKqs3Xv+wkyWlGEcHXyyiwhtXcEuNJWbnC+tZlde2l/gRL
 fYIelMZinK8zMZJkRNHPrIlvS81doVn3wsqBV/GR75DLxRX6KHhlbNKxZW8HGG5g
 z/zMZ+spK2/43zPHa2OFjTpCKVXLoanjr2y0PU6lZw32VKSg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp48wy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 05:35:25 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f82fc81085so1927035ad.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 21:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798436124; x=1799040924;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=C4opZyDgwTuhicSzWS/ctGdkDJBV0RQR3wlmFnyJu7g=;
 b=jT3R5Wvm8LKQNQJoCQc3+6mfbKrhNATv/WWOfP1Ic6kdGb6vai0GaL0vuH4ElwGjqJ
 KyX8hU2CHvlVkEM6bNkfLvi4OXxjLI64aRp2YjSD1W4m0J++Bcydw4LYUsiKTkBi8qQL
 +uajMkDDORqYYnzzw+qwrvun0/e9X7+6qwdp39od+Hb/ulsr/+0Nn+EikDf8aYTzK7Xz
 5s03qKDjbmdaewOkt/vhXVvOn/G0ndDpPeI8lQkdYuD5y0OuoYeJbphlY6xSWA61w8G+
 6CAi+gu+AJ7GlvtFZNjXFooU4pzG3UqQestko89l9PDDDKlSRoBVbDbr/n1kbnGwp1DF
 soAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798436124; x=1799040924;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=C4opZyDgwTuhicSzWS/ctGdkDJBV0RQR3wlmFnyJu7g=;
 b=oPQv66179iHs7iKeJnokYSxkm8kn1tWLqSaPUJtB9g24W/U94pIbWjgs/vXZ+aArJ4
 Hpk0jvXQmw/jvRZpaKIdZe0gOziYZrRYN5QoEEkwAPyjw9TPTsUpt7RECHz6mmUqVZ6U
 nQNd9fwyFI6tmcydQyXuLjTWOgNKyBZsd9tV+mf6g4lj5Kr15rCo31zwn/pZZ2gf1Tvu
 fieLFqT3/Zm3xSqaQj3SqtQFSRqLZH5UtIQIPR7xIdVmJNN/tRRZM0HmrlTPxiSlCuGu
 +fhnsGMmvpkD9FdIlkJ0cM8eeM69gu6d2u4+wzJNYBkjSKsIcJIrX4tLLLh/o2nTXqF+
 /b0g==
X-Forwarded-Encrypted: i=1;
 AL+hErHpsAYcx5Krkxsrqiycd6FaLpgz26VMAyBNBf3Kpj5OU/BiNu+hJbecbpo6U9RddcfjjnhTofePJLI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8QL73zw8NX6o8YkbxQmS82zPWMF7SOVc37tbEWP+AVVcpI8Zk
 /HLJ1fnyxG6bpMCZKVb1QZkXhITwnHQH+eXEHtjvNrMyArGx5vS3oP/799Vs/Fb7J0j4Ki9y7af
 QQKao65HrbOjVR+eaNb4atb9tbmw18AQR+zRFmSp000jSCgNbvoYv5JvopFmhqOMuGNEH79A=
X-Gm-Gg: AZFdTZfW+w5YFm+TGIie2aN7hXcygb1SzceksQCA+zvX5kfcCvr/K6wBzjj+08L07lg
 1nH/qUEqiAmnvnwTalyb0WcGuzxMiVweW9K1pfUbPizKZ4wES5aSxFcda7iBPddSRgc6fuyh4DN
 nW2Ftzdzpn/nhZPGPfWSvRHzJzjqYdTAK71dYCgnWCpC1kIR1sT7wWO1wwt1YQGm1hNdfHj0nL+
 KVnSUErBpWUeeUJmY3IO4z/617+zmncKBSqbpnB8Sh89phIZoHaLSp4bpUd9p/fMNrIFBcIGt2Q
 M0zX/XMbSWdEQuS0zZHBXxLY5dlLZ/aaAlB09QkVEXKqdASzLOZ4Szq9lNkuMixMPhVFX6DxGax
 mkLjSqAjqeFhVC6DMWERhsCx/T4kEa4Ip1TdBrr9ARZAgzoeFPjwii56qSnPCaNIrECVNYqJWed
 I/+uFwhvEaqOuKdAs=
X-Received: by 2002:a17:90a:d888:b0:3bc:a2c:c84b with SMTP id
 98e67ed59e1d1-3bc0a2cc9ecmr5871457a91.33.1798436124054; 
 Sun, 27 Dec 2026 21:35:24 -0800 (PST)
X-Received: by 2002:a17:90a:d888:b0:3bc:a2c:c84b with SMTP id
 98e67ed59e1d1-3bc0a2cc9ecmr5871425a91.33.1798436123423; 
 Sun, 27 Dec 2026 21:35:23 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm35444728a91.4.2026.12.27.21.35.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 21:35:22 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Subject: [PATCH v5 00/26] accel/qda: Qualcomm DSP Accelerator driver
Date: Mon, 28 Dec 2026 11:04:31 +0530
Message-Id: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOf0MWsC/2WNywqDMBBFf0WybmQyxFdX/kfpIuqkptSmJiot4
 r83sdBFC5eBC+fcWZknZ8izY7IyR4vxxt5DyQ4Ja3t1vxA3XegMAXMoRcHHTvEFeVESdkILyLB
 iAX440ua5D53On+7n5krtFO1I9MZP1r32TwtG7m80BHheKUCqoIJO1tb7dJzVrbXDkIbD4vYiv
 7YQEDQZA7wsNWqUKtPQ1ONkfsxt2966T/P47wAAAA==
X-Change-ID: 20260817-qda-v2-78e2d1f10529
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798436112; l=16643;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=MDK5nOH87b5GRRPjiCAaEArKGNacLH6fBqx4zRCoimo=;
 b=BezjC7XXkyTIga4icaEJC1GC/2zYCC6SjvbmXbo/5sF6CLfgVm+9BBp9wWKH5Glt5wWfjy8yp
 03v+B0JzT93B4HDyxL/SUMRk6IrVQDjYlG6Uxo5OB7Gb0gDFSWf+PFt
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-ORIG-GUID: c-WehcK3wmjGpJkG2tdQCcB2eHPu_Fcf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX4E1dgnKrwaEn
 V7U11e4nmI5qTkA5h8Ux8oECfOpui0SohNNEj1MYZNNQ0zjfHDchlSS+z41mLXHs3eFrR84TRiA
 lYP8UB8HCsVgVaq8pRRxEG5RVE3rILVsm8xB2j8qIoj+CGWxNqvq6CtENtdH74tMz0FQqyODVDJ
 3IB8XWjskwi+RlnGvr9NlrCnEb6S7M8ufRBYqFYUZTfVKslwKmQORUJGFPRMr3JJUBOtyg3uw3I
 Q2k8XnRof5X7QxZRDwvtfVZ4QOQBMYX90qtmSS/lQrfuGNHYZveAhGDUK3isGHgoufEvVHvep8g
 Gp67YzhKhftnFGE9abxzwFs7j4BDAddvTWOnjysyXvQcszm9b7azCy0P06DFWx1G+Dj6Rx/vUZa
 WqmDYpzorvKaixfvA5vm0U4dwvPaI4imNU6r9Ttb1p+FcXLreffwmLtFIJxLt00Z+T4kgaxVt+r
 o16QqySSq9YZo8KerKA==
X-Proofpoint-GUID: c-WehcK3wmjGpJkG2tdQCcB2eHPu_Fcf
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b31f51d cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=o1evDD71sZsmUWqdlQwA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyMCBTYWx0ZWRfX081hbRHR4sOl
 8hF1AQr4+Sd44cyvlM4iK1k2sdG6uW4gMBNRfj22/YzA6kF0ImpTqKkBbJQvRXV3qd9zgbwfDxg
 Q7AbLi4DJ29feninNut6Eg8GJLKeBXg=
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

This series adds QDA, a DRM accel driver for the Hexagon DSPs on
Qualcomm SoCs. It is meant to replace drivers/misc/fastrpc.c. It speaks
the same FastRPC protocol to the same DSP firmware over the same RPMsg
channel, and it binds the same devicetree nodes. It adds no new DT
binding or compatible.

Existing user space keeps working. The series also adds a separate
module, qda_fastrpc_shim, which serves the /dev/fastrpc-* ioctl
interface on top of QDA. A distribution can therefore switch from
CONFIG_QCOM_FASTRPC to CONFIG_DRM_ACCEL_QDA without breaking FastRPC
users.

Why a new driver
================

drivers/misc/fastrpc.c predates the accel subsystem. As a miscdevice it
implements its own buffer tracking, buffer sharing and per-process
state, all of which DRM already provides as common, well-reviewed code.
It keeps buffers in driver-private per-file lists, accepts raw DMA-BUF
fds, user pointers and inline data as invocation arguments, and keys
state on the calling process. Each of these has needed driver-specific
fixes over time, and none of that code is shared with any other driver.

Converting fastrpc.c in place was discussed on v3. The conclusion was
to build the core cleanly on accel, and to keep the historical
interface in a separate shim module that can later be deprecated and
dropped.

What moving to accel gives us
-----------------------------

- GEM provides buffer lifetime, reference counting and per-file handle
  tables; DMA-BUF import goes through PRIME; device registration, file
  handling and unplug follow the accel/DRM model.
- Every buffer argument is a (GEM handle, offset, length) triplet,
  checked against the buffer size. The accel UAPI accepts no user
  pointers, raw fds or inline payloads.
- Each session gets an IOMMU context bank of its own. A buffer that
  belongs to another session's context bank is rejected. The one
  exception is the ADSP, which has too few banks (see patch 26).
- No state is keyed on PID or TGID; isolation follows the open file.
- Context IDs carry a sequence number, waits are interruptible, and a
  DSP crash fails pending invocations with -EPIPE and later ioctls with
  -ENODEV instead of hanging or touching freed state.
- Both interfaces share one implementation of the protocol, buffer and
  session logic, so a fix lands once and applies to both.

Backwards compatibility and the path to removing fastrpc.c
==========================================================

qda_fastrpc_shim (CONFIG_DRM_ACCEL_QDA_FASTRPC_SHIM) binds to an
auxiliary device the core creates for each DSP domain, registers the
same /dev/fastrpc-<dsp> and /dev/fastrpc-<dsp>-secure nodes as
fastrpc.c, with the same secure/non-secure rules, and translates the
legacy ioctls onto QDA sessions. The core is keyed on struct
qda_session rather than struct drm_file, so a session can exist with no
DRM file behind it.

QDA and fastrpc bind the same compatibles and create the same device
nodes, so they are mutually exclusive: QCOM_FASTRPC now depends on
DRM_ACCEL_QDA=n (rather than !DRM_ACCEL_QDA, which would still allow
both as modules).

Shim coverage, against include/uapi/misc/fastrpc.h:

  FASTRPC_IOCTL_ALLOC_DMA_BUFF       supported
  FASTRPC_IOCTL_FREE_DMA_BUFF        -ENOTTY, as in fastrpc.c
  FASTRPC_IOCTL_INVOKE               supported
  FASTRPC_IOCTL_INIT_CREATE          supported
  FASTRPC_IOCTL_INIT_ATTACH          supported
  FASTRPC_IOCTL_INIT_ATTACH_SNS      supported
  FASTRPC_IOCTL_INIT_CREATE_STATIC   supported (Audio PD)
  FASTRPC_IOCTL_MMAP / MUNMAP        supported
  FASTRPC_IOCTL_MEM_MAP / MEM_UNMAP  supported
  FASTRPC_IOCTL_GET_DSP_INFO         supported
  FASTRPC_IOCTL_SET_OPTION           supported (poll mode)

Known behavioural differences from fastrpc.c:
- INIT_CREATE with the ELF image as a bare user pointer instead of an
  GEM handle fails with -EOPNOTSUPP.
- INIT_CREATE_STATIC ignores memlen; the Audio PD remote heap size
  always comes from the devicetree.
- Mappings are tracked per open file. MUNMAP with a length other than
  the mapped one is refused, and so is mapping the same fd twice with
  MEM_MAP.
- An invocation on the reserved init handle (1) is refused with -EPERM,
  as in fastrpc.c.

Proposed plan: merge QDA together with the shim, then remove
drivers/misc/fastrpc.c, then deprecate the shim and eventually drop it
once user space has moved to the accel interface.

How a client runs code on the DSP
=================================

Tomeu asked on v4 for every ioctl a client issues. The driver never
takes machine code: a compute kernel is a function in a Hexagon shared
object that the DSP loads itself. QDA carries the request to load it and
the calls into it. In the style of the Thames example:

  /* pick the node */
  fd = open("/dev/accel/accelN");
  QUERY(QDA_QUERY_DSP_NAME)                -> "cdsp"

  /* create the DSP process from the DSP's process loader image */
  elf = GEM_CREATE(size); mmap via GEM_MMAP_OFFSET; write image
  REMOTE_SESSION_CREATE(elf)               /* DSP checks signature */

  /* load the shared object: an ordinary invoke on remote handle 0 */
  name = GEM_CREATE(); h = GEM_CREATE();   /* name in, handle out */
  REMOTE_INVOKE(handle = 0, sc = OPEN(1 in, 1 out), { name, h })
  example = *h;                            /* DSP resolved and loaded it */

  /* call the function */
  in = GEM_CREATE(); out = GEM_CREATE();   /* or PRIME_FD_TO_HANDLE */
  write values -> in
  REMOTE_INVOKE(handle = example, sc = SUM(1 in, 1 out), { in, out })
  /* synchronous: returns once the DSP has replied */
  read results from out

  close(fd);                               /* releases the DSP process */

There is no bind step and no job/fence: the invocation carries the SMMU
address of each buffer it names, and the call is a synchronous remote
procedure call. REMOTE_MMAP keeps a buffer mapped across calls when the
DSP needs it longer than one invocation. Documentation/accel/qda/qda.rst
has the same flow with the full argument structures.

Changes in v5
=============

Process
- Keep the change-id of v3 (20260817-qda-v2-78e2d1f10529) so that b4
  diff and trailer tracking work from here on. v4 was posted with a new
  one by mistake (Krzysztof).
- Add code in its final form in the patch that introduces it, instead
  of adding it and rewriting it a few patches later. Match data is
  added together with its users, and comments that refer to later
  patches are gone (Krzysztof, on 02, 03 and 16).
- Use for_each_available_child_of_node() where the scoped variant was
  not needed (Krzysztof).
- QCOM_FASTRPC depends on DRM_ACCEL_QDA=n so that the two cannot both
  be built as modules.

UAPI
- Define struct drm_qda_remote_attach with its final layout in the
  patch that adds it, instead of growing it mid-series (Arnd).
- DRM_IOCTL_QDA_QUERY: each query type's payload is a member of a
  fixed-size union documented in the header, bytes the type does not
  use must be zero, and a reserved member fixes the struct size. See
  "Open items" for the single-ioctl question (Arnd).
- DRM_IOCTL_QDA_REMOTE_MMAP returns a mapping handle and
  DRM_IOCTL_QDA_REMOTE_MUNMAP takes it, so the driver does not trust
  user space to describe a mapping it already knows. A mapping holds a
  reference on the buffer it maps.
- An invocation on the reserved init handle is rejected with -EPERM, on
  both the accel UAPI and the shim. Without that, an unprivileged
  client could send a root PD attach without going through
  REMOTE_SESSION_ATTACH and its CAP_SYS_ADMIN check.
- REMOTE_SESSION_CREATE rejects process attributes outside the
  unprivileged set unless the caller has CAP_SYS_ADMIN, instead of
  forwarding them to the DSP.

Lifetime and robustness, from an internal security review reported on
the v4 thread:
- The DSP-crash flush no longer drops a reference it does not own: it
  and the response handler each claim the response reference, and only
  the winner completes the waiter (13).
- A GEM object holds a reference on its context bank and that bank's
  device, so freeing a buffer after the channel or the session is gone
  no longer uses freed memory (04, 06).
- Context banks get of_dma_configure() so that a missing SMMU defers
  the probe instead of leaving a bank without its IOMMU domain; a bank
  that fails otherwise is dropped and the channel comes up with the
  rest (03).
- DMA-handle arguments are bounds-checked like buffer arguments, and an
  argument without a buffer no longer carries an address to the DSP
  (12).
- Shim MEM_MAP no longer publishes a mapping before the DSP has made
  it, which closed a use-after-free against a concurrent MEM_UNMAP (19).
- Teardown waits for releasing a process and removing a mapping
  uninterruptibly, bounded by a timeout, since the memory behind them is
  released as soon as the request returns.

New
- 26: let the ADSP share its last context bank between up to five
  sessions. It has too few banks for the FastRPC daemons plus
  applications; every other domain and bank stays exclusive.

Documentation
- "devicetree" spelling and an ambiguous "they" (Daniel).
- New "Lifetime and Teardown" section stating what a buffer pins, when
  a context bank is freed, what runs under drm_dev_enter() and the
  unplug order.
- The usage example now lists every ioctl a client issues, including
  how the shared object is loaded (Tomeu).

Open items
==========

- "label" (Krzysztof, on v4 21/25). QDA still reads the DSP domain from
  "label", like fastrpc.c. "label" is a required property of
  qcom,fastrpc.yaml and is restricted to an enum there (adsp, adsp1,
  mdsp, sdsp, cdsp, cdsp1, ...), so the values are documented binding
  ABI rather than free-form names, and they are also what existing user
  space relies on to find /dev/fastrpc-<label>. The value is
  interpreted in exactly one place, qda_rpmsg_resolve_domain() in patch
  02, and per-domain behaviour hangs off the resulting enum. If you
  would still rather have the domain come from somewhere else (for
  example the compatible), please say what you would accept there; I
  did not want to invent a new property without agreement.

- One query ioctl vs. one ioctl per property (Arnd, on v4 23/25). I
  kept a single selector-based DRM_IOCTL_QDA_QUERY and SET_OPTION, as
  in DRM_IOCTL_AMDGPU_INFO, DRM_IOCTL_AMDXDNA_GET_INFO and
  DRM_IOCTL_IVPU_GET_PARAM, with the payload of each selector documented
  and a fixed struct size. Happy to split them if you still prefer that.

- 64-bit offset/length in the MEM_MAP request (Konrad, on v4 17/25).
  The UAPI offset and size are 64-bit. The wire message to the DSP keeps
  32-bit offset and data_len because that layout is defined by the DSP
  firmware and shared with fastrpc.c; an offset above S32_MAX is
  rejected before the message is built, and data_len is set by the
  driver, not by user space.

Testing
=======

Tested on platforms with fastrpc_test from the open-source FastRPC
user-space library, built with the open-source QAIC IDL compiler, both
through the accel UAPI and, unmodified, through qda_fastrpc_shim:

  fastrpc_test -d 3 -U 1 -t linux -a v68

User space
==========

- FastRPC library: https://github.com/qualcomm/fastrpc
  (accel support: https://github.com/qualcomm/fastrpc/tree/accel/staging)
- QAIC compiler:   https://github.com/qualcomm/QAIC

Patch organisation
==================

01      Documentation and MAINTAINERS
02      Driver skeleton and RPMsg binding; QCOM_FASTRPC depends on QDA=n
03-04   Context-bank devices and per-session assignment
05      UAPI header and DSP name query
06-07   GEM buffer allocation and DMA-BUF import
08-09   Legacy ops table, auxiliary device and shim skeleton
10-14   Invocation: contexts, RPMsg send and receive, argument packing,
        invoke ioctl, invoke through the shim
15-16   DSP process creation and release, and through the shim
17-19   Remote mmap and munmap, and map/unmap through the shim
20-22   Root/Sensors PD attach, Audio PD attach with remote heap, and
        attach through the shim
23-24   DSP capability query, and through the shim
25      Poll mode for invocation completion (accel UAPI and shim)
26      ADSP context-bank sharing

Previous versions
=================

v4: https://lore.kernel.org/all/20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com/
v3 (posted as "v2"): https://lore.kernel.org/all/20260817-qda-v2-v2-0-69a02e9090d4@oss.qualcomm.com/
v2 (posted as "v1"): https://lore.kernel.org/all/20260519-qda-series-v1-0-b2d984c297f8@oss.qualcomm.com/
v1 (RFC):            https://lore.kernel.org/dri-devel/20260224-qda-firstpost-v1-0-fe46a9c1a046@oss.qualcomm.com/

v4 used a different change-id, so b4 diff against v4 needs the v4
message-id given explicitly; from v5 on the change-id is stable.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
Ekansh Gupta (26):
      accel/qda: Add QDA driver documentation
      accel/qda: Add initial QDA DRM accelerator driver
      accel/qda: Add compute context bank devices
      accel/qda: Assign a context bank to each session
      accel/qda: Add UAPI header and DSP query ioctl
      accel/qda: Add buffer allocation for the DSP
      accel/qda: Add DMA-BUF import
      accel/qda: Add legacy ops base and auxiliary device
      accel/qda: Add legacy FastRPC shim skeleton
      accel/qda: Add FastRPC invocation contexts
      accel/qda: Add RPMsg send and response dispatch
      accel/qda: Add invocation argument validation and packing
      accel/qda: Add the invocation ioctl and teardown on unplug
      accel/qda: Add invocation through the legacy FastRPC shim
      accel/qda: Add DSP process creation and release
      accel/qda: Add DSP process creation and release to the legacy shim
      accel/qda: Add remote memory mapping to the DSP address space
      accel/qda: Add remote memory unmapping from the DSP address space
      accel/qda: Add remote memory map and unmap to the legacy shim
      accel/qda: Add remote attach to root and sensors protection domains
      accel/qda: Add Audio protection domain attach and its remote heap
      accel/qda: Add remote session attach to the legacy shim
      accel/qda: Add DSP capability query
      accel/qda: Add legacy shim support for DSP capability query
      accel/qda: Add poll mode for invocation completion
      accel/qda: Let the ADSP share a context bank between sessions

 Documentation/accel/index.rst          |    1 +
 Documentation/accel/qda/index.rst      |   13 +
 Documentation/accel/qda/qda.rst        |  399 ++++++++
 MAINTAINERS                            |   11 +
 drivers/accel/Kconfig                  |    1 +
 drivers/accel/Makefile                 |    3 +-
 drivers/accel/qda/Kconfig              |   45 +
 drivers/accel/qda/Makefile             |   21 +
 drivers/accel/qda/qda_cb.c             |  206 ++++
 drivers/accel/qda/qda_cb.h             |   29 +
 drivers/accel/qda/qda_drv.c            |  345 +++++++
 drivers/accel/qda/qda_drv.h            |  261 +++++
 drivers/accel/qda/qda_fastrpc.c        | 1646 ++++++++++++++++++++++++++++++++
 drivers/accel/qda/qda_fastrpc.h        |  487 ++++++++++
 drivers/accel/qda/qda_fastrpc_shim.c   |  804 ++++++++++++++++
 drivers/accel/qda/qda_gem.c            |  173 ++++
 drivers/accel/qda/qda_gem.h            |   61 ++
 drivers/accel/qda/qda_ioctl.c          |  664 +++++++++++++
 drivers/accel/qda/qda_ioctl.h          |   33 +
 drivers/accel/qda/qda_legacy_ops.c     |  216 +++++
 drivers/accel/qda/qda_legacy_ops.h     |   84 ++
 drivers/accel/qda/qda_memory_dma.c     |  109 +++
 drivers/accel/qda/qda_memory_dma.h     |   24 +
 drivers/accel/qda/qda_memory_manager.c |  309 ++++++
 drivers/accel/qda/qda_memory_manager.h |  107 +++
 drivers/accel/qda/qda_prime.c          |  222 +++++
 drivers/accel/qda/qda_prime.h          |   29 +
 drivers/accel/qda/qda_rpmsg.c          |  374 ++++++++
 drivers/accel/qda/qda_rpmsg.h          |   26 +
 drivers/accel/qda/qda_soc.c            |   63 ++
 drivers/accel/qda/qda_soc.h            |   49 +
 drivers/misc/Kconfig                   |    1 +
 include/uapi/drm/qda_accel.h           |  343 +++++++
 33 files changed, 7158 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260817-qda-v2-78e2d1f10529

Best regards,
--  
Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

