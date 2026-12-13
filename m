Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE8D606A327
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=URF8iqrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cqm+fVUY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D563810E210;
	Sun, 13 Dec 2026 14:41:59 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB8A310E210
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:48 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDETLu74138289
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=7P2LOoaPqCRsHTcnBChvdK
 7hDrMx1I9PKX2xdei4LT8=; b=URF8iqrYARUQ4jg6Lf9TwLF0diyoJO1yadWwvl
 gO9nxKd5rKIHZLxRQDRydNYNfqe7NJQuYp+J97Gb4fwzhd+d1Yg4Jt56zjfheVAE
 rv0LvgOU3PnfB/BLm5r50Pa9fRFMqj8cJZX3uCnHWV0XMJLHSe07mSiUxQrF4a6n
 xSeGzIAzj5WNRQnUAsorpqj69Vtf4v8iaLEBLfvRs/v9/9rLRg0w6+WJOdi4k1Ur
 jAKPuFRMmwNU/N7nvXhqJchqUM0Muer+bTkWdpMHcLhfiMJrdmiqb4bumruKGVLw
 ujbCitou3jWeKTqidNhBb2cO7eo2NkcR4MxTV8Dn/Adxri6A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj32twa-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:41:48 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a65fca25so3573664eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 06:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797172907; x=1797777707;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7P2LOoaPqCRsHTcnBChvdK7hDrMx1I9PKX2xdei4LT8=;
 b=Cqm+fVUYDLu0Wh7udwDPa9WEoLmuAtLzway9yoVjT4dmdfHfzZX6Do3wfnYgIsFtpP
 w3MRr6o2iTjD3DqJy5n5kXGPkrhkcomPmvzcxnvwXBY8DtbUU73ptwO73MdAwEK8S4vr
 zLSoybRK5rf9HdkhhuzGiWYOAOE6ed9+FQZf/hFWOFfF0/X+9+9Z6SAEnr3/nWB13VW4
 FvT6s6WkwWAhjQwxzHchkRFIxnIR5xcLFJkQXqFqwNfceoxw6h8EKGZHL21zXBHeEvKF
 qoy5gpE8QC/C6pVAiKdaK2PzUttV8OBra0gNyIU3nMj8OR/Mb3BoT4M6uCcOftN8OdmB
 nyKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797172907; x=1797777707;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7P2LOoaPqCRsHTcnBChvdK7hDrMx1I9PKX2xdei4LT8=;
 b=0Y2rv7iwAMYMxsmcps1NHqdkjrO8BU+oYDAXdMTghwATXdaNugW5XvpJqF05cUTZ4a
 4fuhry4F/Nt4YoFsX/GAwsAM9ugK0UYqZ7uBPeLDnoBjPs4ksH7lP29gQGmg/ziROpqY
 Wqfe6budKf3yiE2vvdefglpToXIY4JBAQnFsTN0VuY5V7xh9dwnBJlvErzUCl56qUw4l
 pjxgQMVJ76veMv1h6hbbcEUStDD/QlGGM6jgfH+I64yTgl47OnvC1gfIuOpZS0oNLizG
 Tb2eLCLWm7jyuGqitKKLP7VcjaaYoxzs4Of3ZbheNkqDOKJxP0sVtRZpx+Ws8XDDd/As
 Xx5A==
X-Forwarded-Encrypted: i=1;
 AL+hErGvz6yhbfkNAsKLgZDG7rei9DpmAsElcxlyW0kg4QcvuFoke6RgB6jxWNukfEn15uO3Uhh4J1pJtds=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhOl01j6J6e39MkCLzsaBMme2Xc5Jkt6LcPpPtX3KHBJIZIPd4
 X2vFLanAiuIVie9t6QkUjsvGYQwEdkPTtH9AzhnootQERBIvDKA/E/5JIWDLdo/NQIkHOZ085Q2
 Nt9Yzhv97zR8SFQ+JmkyTQ1YYTa9Eqy0bCCW9iCOz1jlrZdMrDOflHs2I3hJj9fV3fz21A3E=
X-Gm-Gg: AZFdTZd7a1jj02A0ZkcOzsIpULqJqNDu/lRCEbPmdwEnCjN0l6qcJQt9rwme29KOr8J
 r1N+ErQ3Z0q/jV8WHNvdsfCKvBZ8L2vNH3ctN8V1kgLQKC1i4rwde7XK/Iuo1oPBDJvFnA6wOVU
 OLt9D9KZWmxjo3ICClIPN9r7qGdJm6C0arcqVS7NYzoIe8cAJW7CWJgXPojSWTxmNZQOrxGaNLk
 8P37oE01W44rSdJ26+X3GFI7aIJsfYKK+yxqjkatsEqXVrQGt68nbLIsnMTjY1lsCVDJZ1mC/4E
 E7QcRAx3WtQGc3YGFZCFBbSdsyadXx/ZjULiUHb51TiXpRrzx50iWDN7doVrV5q2ChNXYYWKtE0
 OGL+Fne7ahIfUEzMBv60lXv5+BxiSHLp1VsKLT73v8766xHVKPbjd1Z5rG11nM3pjnaYKwXf8J3
 IvvoOLZPpO/eMIJCctHevgJxzB3s6SQSKtZE0URQLrzu4=
X-Received: by 2002:a05:7300:238e:b0:384:3123:a0cb with SMTP id
 5a478bee46e88-389fc952f90mr4140723eec.27.1797172907234; 
 Sun, 13 Dec 2026 06:41:47 -0800 (PST)
X-Received: by 2002:a05:7300:238e:b0:384:3123:a0cb with SMTP id
 5a478bee46e88-389fc952f90mr4140690eec.27.1797172906687; 
 Sun, 13 Dec 2026 06:41:46 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7289021sm18961778eec.2.2026.12.13.06.41.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 06:41:46 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
 Andrey Derkach <gabin278@gmail.com>, Gray David <3059305632@qq.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/2] misc: fastrpc: Fix dma-buf use-after-free across
 channel removal
Date: Sun, 13 Dec 2026 22:41:36 +0800
Message-ID: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: h8QcrvEDyChAf9_-DLs0UdR_g9hoMxU5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX6KLb7wX2Cn/S
 /GTQSO4ltAqhcBVCdsa0+438zeZD+sguBVmfmHqCWdVtO8R8E5IDh8timTKiQ8svS2hOV+Mymth
 a/SATcAJh+7wbKVW6NozDKKkf2/Wsu70xkMC9PSRSxoo6cRxrXHHeGNTDecUohJhAT4CblQYesY
 BPqY3uEknBm5RwuSokiD9ThdQxrv7gY3bInR9WP14dcTZkcgBY/oqnyeD4KuBykNvwbt8RM/g7v
 RMt3SuzN0agsjWOHWx8m+KnksiAmwnpJLi2dZIaqkKjMMjd+cki4QdvpjG8s0osCFSmmxle0W9n
 8SL2ypmrcT7JPN2gKnFksVY8UKq0C3Z/AVvNXkyRWqv4Ck0BZdH3oGc9yOXvIODFgovPE98bm/+
 T7sl3ddjEJHfiiJJ3zoSqfJ0auY2/KZw+HWuninFHbfUbRuh8xVHUR6pEJw8BTeLL6OZWzayEUi
 FX0D1OcQ//Hm1iMHlFw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1eaeac cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dZbOZ2KzAAAA:8 a=cuKj73CCySDA2O7j-kgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NyBTYWx0ZWRfX3ZekC18vVeic
 t6WEn/izb7GNkOW5kDkJJ6SiO/wG1ozfXeVn4yZWsnEFh0TmRcRrV1q22jYc27PaLeEZ35KYgCU
 UZhFvkNKkgiZx1wOMGp0uiJU3Nirs4w=
X-Proofpoint-ORIG-GUID: h8QcrvEDyChAf9_-DLs0UdR_g9hoMxU5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130057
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An exported fastrpc dma-buf can be released after the fastrpc file it
was allocated from has been closed and its channel removed, e.g. when a
fastrpc daemon closes its dma-bufs in response to the remote processor
crashing. Two things the buffer depends on are gone by then:

- Patch 1 is for the fastrpc_user. The dma-buf ops dereference
  buf->fl->cctx only to strip the SID bits from the DSP address. It
  now saves the dma_alloc_coherent() handle in the buffer, so it
  doesn't need a reference on fastrpc_user, which would create a cycle
  through fl->maps.

- Patch 2 is for the compute-cb device the buffer was allocated
  against. fastrpc_rpmsg_remove() destroys it, and its IOMMU domain
  with it. The compute-cb devices are now kept for as long as the
  module is loaded.

The patches are independent. Patch 1 applies on its own and can go in
as a fix for the current cycle. Patch 2 depends on "misc: fastrpc:
iterate CB nodes manually instead of of_platform_populate" and "misc:
fastrpc: move ADSP duplicate session creation to the driver".

Patch 1 supersedes Loïc Poulain's "misc: fastrpc: fix use-after-free
of fastrpc_user in dma_buf release" [1] and Gray David's "misc:
fastrpc: hold fastrpc_user reference for exported dma_buf" [2]. Both
take a reference on fastrpc_user from the dma-buf, which leaks every
user PD that loads its shell from such a buffer, as Andrey measured [1].
Both authors agreed to go with this version.

Patch 2 fixes the compute-cb half of the crash that 5cb8f2410bee
("misc: fastrpc: drop the DSP-response reference on channel removal")
exposes, but not the ADSP restart failure Loïc Minier reported against
that commit [3], which is a separate ordering problem.

Changes in v2:
- Patch 1: add a comment for dma_addr (Ekansh), collect tags.
- Patch 2: rebase onto linux-next, where the compute-cb devices are
  created before the misc devices are registered. Invalidate the
  sessions on the probe error path instead of depopulating, and
  rename its label to err_notify. Mention the Glymur SoC resets and
  the dependencies in the commit message. Add Fixes and Cc stable,
  collect tags.

v1:
- Patch 1: https://lore.kernel.org/all/20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com/
- Patch 2: https://lore.kernel.org/all/20261201084430.398721-1-shengchao.guo@oss.qualcomm.com/

[1] https://lore.kernel.org/all/20261027-fastrpc-fix-v1-1-4610a10a2901@oss.qualcomm.com/
[2] https://lore.kernel.org/all/tencent_4FBD978AB910B102E8FBA9CEAA49EFE25E09@qq.com/
[3] https://lore.kernel.org/all/20261127104354.8452-5-srini@kernel.org/

Shawn Guo (2):
  misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
  misc: fastrpc: Keep compute-cb devices across channel removal

 drivers/misc/fastrpc.c | 99 +++++++++++++++++++++++++-----------------
 1 file changed, 60 insertions(+), 39 deletions(-)

-- 
2.43.0

