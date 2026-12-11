Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539DE606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G7f/OxZQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUI67GIO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65E2210E3DB;
	Fri, 11 Dec 2026 17:11:49 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E944410EE4C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:11:37 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuK4n2553278
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:11:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=; b=G7f/OxZQRlcN6voI
 Dle2momRdeJzhumMtSvNrMIvEcO6PdadXTFp2Hffq1uIVrqNbNjAe6ntpP5NVS/r
 2y2saCZCKJqTjo13o4bLhovl2wM2hFHqE0mDkTg1KFndOidipJ673M68zmmNGKHX
 dCRy4qCqopjwU70MDzcrdChBMTQX/dWm7ZNMRvkmaH0md4uTg4FsMj+9zFaVfz+w
 gkFqNu7mzo4+mxJJaknpEvFlwYXVLN0H2uMa+pH+6eUJ1xYcMRxIIimAyrkI92gR
 r+UGlIE+Cpyk5w8kQNUnc4NljOTte2qT774TByV2Qf6n4MkCik6zEWZb5RXAOcyw
 4yFXwQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2dft-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:11:37 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5d5c33529so721236c88.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797009097; x=1797613897;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
 b=QUI67GIO8H6er8fj/c6+ozJpSkJ6uocNjfwLsiL7DvDnkjmiREphlnE8Eb5+NHwYV3
 i5nykQtL1oz1Nyi/QbAeMYgXGbEVBi6T82zTZe08dv0YHoWhm1/XO8yRKqsQjH4JT4YO
 nJMPAEkWX1CUw72sQgpd4LgwTThm4JINGgmVnyGfyzp0BdzHbVfocj2hF3Zxrtoareo2
 /9abLnF14667fUwU9nEQd/blBAVuZXMwHLj5xYykMifCTe7ZMeXxj1DmNNvU/+00Gh3o
 96lkA+KX4PiXwp4WyJertXlItLmuevrXt8jgWxHQ+RAsGimcBhY7MYhxm460Hq30UiVl
 D/2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009097; x=1797613897;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lyKC87wXWuHYgmGsIALLuFfPjkyt8AaLFo8tUqE5wR4=;
 b=agT5BrUPh1Z2oKNQ8V9aodi1b2G4ycljuwU8AmkasQb36pZccWeNEbOyvaKhU2QyPi
 JSAQpiT0OOwx7/iCTMkaIqQshI+jHd634IKi3Y+oBHT+i9YQ0ICMeIO0ZJCwlBep1AWl
 qaQRqaHTRcGABX+H6B7WPMOu7KiESl6zFQAtCqTGGFWBwSDmkF+aXufSLNEPZH7EoPHH
 PxhffepaxEGGXEMpCktY40ImnAW37Ciy6aoESh34xAYjQg+iMupWAOh6kckN5BevTr2A
 e8CHP00NM8T6wRQksH7QzinaUL0Nt79HgOLdlDs0OWU6wWYkE6qVAumqxA+g7wq56IZP
 NfNA==
X-Forwarded-Encrypted: i=1;
 AL+hErGrXVm2aQK6vybdQcAVukLwmXzbGX6Aun2qWzPAMyDJhAm9QBhKsZdjfRBCHVO2k0fC0tGC3Hh1Dc0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/SEL5rpiqnTiSpw4fZkWKqGuo1yBgINwFpQ7nc/+PkxlVJdA2l
 fwim5uaMOqvMwsb1pBMmg9vPOVxcbU2jE/97D0gBUmKmVhU5uHAkZCwpdxuEomEXqgqD5Y45Cpy
 f/XZmsD5IgxlkcZde/ZYFBB4BWZhZckY8RXLtGZKbIF0iLFCjJdtQFtU24KOS79Q07zSuv90=
X-Gm-Gg: AZFdTZfNkCGnjg1eLghy2gMA6KrucyxqGcLny2rrMcXxL48FkE6Rhc10FmOS1R5YtCe
 CLDxSJMX9hFbeMBIflDVYvcS4eRQdx4e1BkSSHdZSNJkao3371YktqOiTcY7wmF4u9wwsjrpJFh
 IjoJrTOjWMtkAmudlQ23q5t/CWswBmZtFh8xX4OInMBBsGV10jbDPG71cYlU6XHLocFiM4d57iG
 8vBZFFgpWGXYKAmLnJCcxOfDXHoiZxPz06wOqSlxUlP9c/ikWtaoa+keoGTi6XWfnhtPOfPc5hK
 rdm7W7KXLaaDI+AQl+VTV3nOMsBbyts81kRWvumIoK3npaWGz8qdDaYe4NeoXT8aKUARBRnt9hg
 PwX2tyyym7kRUy01Myc3yK1bJIauRd38qp+jIqkR53FgyZr081FjULc14fqLkBWeQ9p90DAQuyu
 vFYCQt0HIcP1nz8o3quZYsLUU=
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id
 a92af1059eb24-1b618ecd649mr1554450c88.20.1797009096553; 
 Fri, 11 Dec 2026 09:11:36 -0800 (PST)
X-Received: by 2002:a05:701b:21d3:20b0:1b5:4d7b:9ea8 with SMTP id
 a92af1059eb24-1b618ecd649mr1554428c88.20.1797009095879; 
 Fri, 11 Dec 2026 09:11:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618941205sm7740686c88.1.2026.12.11.09.11.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:11:35 -0800 (PST)
Message-ID: <0c0d7ad6-4c3c-4948-a62e-256de578490e@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:11:33 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] accel/qaic: Hold bo->lock when checking bo->sliced and
 bo->dbc in qaic_wait_bo_ioctl()
To: Bilal Hashim <AeeSec@126.com>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261129065740.864-1-AeeSec@126.com>
 <20261129065740.864-2-AeeSec@126.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261129065740.864-2-AeeSec@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX4bEpHIaRrqAW
 g5eXyWtPGjXGDKFrD8UpIby/6Sej2aJIzFHqxr+77BWIKcnJymu425wH0QrM26ctVCsUwtnRbkH
 OCNyGAvsso15dAkwjd1kcJO1rL6hSzs=
X-Proofpoint-ORIG-GUID: -Nzi9iw3rP2gHvL1mazB0cMqnhRrGzyA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX90bepTVpe6CW
 Xov/5CqBtIH0tWEES1gv3QcQa5WNRZQ3wqMBX8EdCPxBGhZ+UbVoSuGuUVL0rVBarbJ2io0Fc6D
 H+csWzC5QP/dhQz0kZrMrwVXSqhsi9h8TmMzaPw4fq1jfq5TiGlRSTYFViv1b1HsvcEQZI6Nm53
 a9JE3U8jq2Gx5aV6Z51SzA/5fPbNxXtZfSkSTAKNjo3p3vLI+ZtdnnWeVwNYqk0uWiS4IwMo++i
 dAoyuctgyrNFQ2uQcbqcTwYEykzL4RbH3KcFlri6fNmFnFKVoTq2XOVK+4qZ+/NPtuXAKFZ6Mfq
 yjifLEbDiuevxnuN2HgaVaQy0+loi5RjslK0N8Pbk7jSiQjVSzEdhhyqy4hblTLyWlnUYwzK0ER
 HFlsVF3xfH2yN8rTvehCKMDlY3r0Lfwxd7PaJ/I1tk9TdekG8Kgh41k2x/h2Rjp4hvk2W0tqSju
 spkb4YtTF4d6nFF51VQ==
X-Proofpoint-GUID: -Nzi9iw3rP2gHvL1mazB0cMqnhRrGzyA
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c2ec9 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gnbuhwpKAAAA:8 a=aY__0ttBSFHCryHMLf8A:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=HL_VsaX-4L8esMsM0cMV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110068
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/28/2026 11:57 PM, Bilal Hashim wrote:
> In `qaic_wait_bo_ioctl()`, `bo->sliced` and `bo->dbc->id` are read
> without holding `bo->lock`.
> 
> Concurrently, `qaic_detach_slice_bo_ioctl()` calls `detach_slice_bo()`,
> which invokes `qaic_unprepare_bo()` (setting `bo->dbc = NULL`) before
> `qaic_init_bo(bo, true)` clears `bo->sliced = false`. A thread in
> `qaic_wait_bo_ioctl()` can observe `bo->sliced == true` and then
> dereference `bo->dbc->id` after `bo->dbc` has been cleared to `NULL`,
> triggering a NULL pointer dereference.
> 
> Look up the GEM object and validate `bo->sliced` and `bo->dbc->id` under
> `bo->lock` before acquiring `dbc->ch_lock` (preserving lock ordering
> with `qaic_attach_slice_bo_ioctl()` and `qaic_detach_slice_bo_ioctl()`),
> then release `bo->lock` before sleeping in
> `wait_for_completion_interruptible_timeout()`.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
I'm puzzled by moving the code around, which I guess is related to your 
comment about lock ordering.  However looking at the locks, that does 
not seem to be a concern here.  I feel like some explanation is missing.

-Jeff
