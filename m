Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3391D606A6B4
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpJ6BV36;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RWWvYJoR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E00F1129BA;
	Thu, 10 Dec 2026 10:10:12 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E98011129B7
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:00 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BA7qKlL513613
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=qvQnU9sVi8foI2z79NIJwj
 vl6M3rxgkFTu05ec46IHc=; b=jpJ6BV36XEdhlVHKz4ebTjbirooDF8uH/Yz1mu
 ZEGyEl0H9Z1cfQ1hlho+VbKRM3fXUFCaADW/NWrYx3ag8/jAKZ3fEAet1UzIWduv
 87jbnZ6KyG3f14EoEIxZmVaxu7qlKs59dQO3g4dkH/HnbCEjpjcxwhr99tSBp+BG
 7ztOeo/XZRSDpn3Z+k9bTixtRL3Dq9p6FBjtYJOhvR46D5seX/pJ1LyJDLJJZYLn
 anVWVxrKe7ihsanWl9+RX9GrierKTVU2202yQR5LDwUF9GPKqCHU3Jq+ooxf8cQe
 6R9MbRsWtocBmOUSIw/stlQ9sak6/EBrNJDkdx/FuFIcA8IA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k38wb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:09:59 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cd60e4e8bc3so1234059a12.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796897399; x=1797502199;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qvQnU9sVi8foI2z79NIJwjvl6M3rxgkFTu05ec46IHc=;
 b=RWWvYJoRiAb23gMJPioi8zItcjjrCk9bt4qx0/8OgN4bGTX5cIwq2ir1qZtKN15kjy
 p5GtJRWqiP0m8FfQMSZU+WnMWRl0AOhjV05ym360RCx4e1VBya2rOrA8PLuyHHhNqPs3
 XeWGo7VvrFDAdaskvBOJAUK7bggmSEEN164/DBVwpaEWSlUfoldz2J0PLdG+aYdTdf0N
 KXTW+2z1edCICMw1nOTHzaEWr9yyiH0rQX5/O2dTv1PJTh++JImfVX+TlRUwaVfJf2q8
 BcZt4n6gG0aUuy+sxGxK6Ekl29zEUga+feVVQn6NbPvFySFxezeRHtUE9W4bb73ofQWd
 w+3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796897399; x=1797502199;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qvQnU9sVi8foI2z79NIJwjvl6M3rxgkFTu05ec46IHc=;
 b=mzD8stOsgW5SKv1DekVZOEURO+V53o8MVoKt7VAmGO7ZyOOhpLlp7rmnPmSGNYw5b4
 G/v7FNwpZI8gRnuaGkENX/xky5KE3JusFgA+ADPdr4dCnbNtBehQCpZQreFchjg/uHIB
 MhkbPXzwTDwFU4UWZosTvr9LonZloYMKeiUv3jcnXb+gxOiISdTcXnbtHWL+/KnJgqEP
 KPIUGSi7MzKjFe0UMLdyjnVbL6bGEFrhV247x0BQCC36mlZwWTi4WHZ9IJ+ql0giGmSL
 jGli0GB4eqCPkbAu4Bgl8FZKzxad1CO67rNF+O7UT5AChJyOOkjgdD8FV1r97UQJugR5
 q9Ng==
X-Forwarded-Encrypted: i=1;
 AL+hErGmUBR9Nfiv/HODScsFaPoB5SIU2cKqZxL8QPpzKE2xX1dmyf4rf6yOszYhmiklN9x9J66o9eM0XM0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFQdAOz2/lZ125L60eN8STSH7MoUpOdiIPfO8gFDATRM3TciYsw
 0gY5t1xxHfvH7mpdtZFLbhR/bskMTPXXpURLfXaIIHHqZ05/0VkKGFb2k/ozGHnGXaBPlnrVOh7
 lWTP61/txjECZrbRruAfDVrMd3Iz7EbJ6fPvE7Qa0Czd4q5yNx2B9N8J3nZJyMRF9tW0L67U=
X-Gm-Gg: AZFdTZf9mCKY24UV2W7Qw4jqR1R8GRz4vgRS+qxHSxNNmADseCJ0QOFYuP/G8L9N2r8
 o5eWPb5SBw0UVmox7JsaFiZb2kNpzkEo9ukwDPrW0yQl00NsjcvLmIO3ALbLrUt1Fk8p5Oehxmb
 aMjxwRViZPC8mUkmUd9QKYdGviG9MN+UzHi0QyKHgHOvNaY1hurP9yVqcvCbkBXmIHbhDSQQ6kA
 Z9AJXcbBhVV9B7MibxObBIsekYckb3bTPRTqHDSK08QQf83CPnV+ZZzeb+JC13FpYqslvGosFLb
 H1mX0EflsaajMjceb590vwukarJ79Rca6DyshPmreaHcVTh4VpEy6lJH3wCZo49A+5jqFIIoLQr
 5EJ444FL4AoRjd+L3b9aFWAbLiBOPAKAeiD9DR/lAXQpr1iNb3F0GWRbellM=
X-Received: by 2002:a17:90b:2f4d:b0:3b7:e56c:f3fe with SMTP id
 98e67ed59e1d1-3b86f864f6bmr5770430a91.67.1796897398925; 
 Thu, 10 Dec 2026 02:09:58 -0800 (PST)
X-Received: by 2002:a17:90b:2f4d:b0:3b7:e56c:f3fe with SMTP id
 98e67ed59e1d1-3b86f864f6bmr5770407a91.67.1796897398413; 
 Thu, 10 Dec 2026 02:09:58 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d398a1bsm3382830a91.8.2026.12.10.02.09.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:09:58 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: add multi-domain context manage ioctl
Date: Thu, 10 Dec 2026 15:39:53 +0530
Message-Id: <20261210-b4-fastrpc-mdctx-v1-fixed-v1-0-6f6e56bac731@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAHF6GmsC/yXMQQrCQAyF4auUrA1kQp2FVxEXbSbVCNYyGUuh9
 O6dweXH4/07uGZTh1u3Q9bV3L5zRbh0IK9hfipaqgYmjoED4djjNHjJi+AnSdlwDTjZpglJOBJ
 f+0jEUP9L1ja09v3xt//Gt0ppQTiOE4wn/+B9AAAA
X-Change-ID: 20261210-b4-fastrpc-mdctx-v1-fixed-0c2602546002
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: NWCKqzpzluT7p_VT5ycdnoXNPHjZrQRb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfXykOz4l1N7H4o
 UeyJBIsIPcH0+09XFDpP/XE+rq2XXsnwCHr5bt1RKdDyabyIBnaES1M0iSap2bMaas+jPw/hBWM
 LQa3OfWnjEHXMWfQSy/wbeKg5JiTekg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX4pjW3ft6vye4
 5J08aVazGW1fyrmLg2Wj9FL5fM5KljoeWA3C4wzKKlYNcaxPkAmlFz53M72gn5AyytbPwr5QO+M
 a6B8Q0lpWkGl6pcontuf+883934s6UKeT0N+3aK8+iooVWPUSg3M4T+aI6DtHLEYnUuzGXZJCWY
 z+qwKnLEj1SmQsbBQ8kUxxWplGQ2qaHoMsV0IM8BQxszRnH7LYmW4rwS0xKFmQKTzP1RHAKYPxA
 cDRZFUhHqnm3Bv/DJ5UrBsMxDqqATmA44izjCri4BAy6NgpAVAQ3SooLF/x8keYKpbT9DrXGUxA
 mNZ9ZakWDnVU6HhKHNKr2hh45cLpENe3ZQLrwt0+5zvIA5hfzRDU6aORbnessHmfSXoSq/cCOjS
 zU8jgFKh51z/uNPAyQVH8BtCCaqs6FpLWjBXGjG/yvW4zzOF4IY41yvfos1pdUDtql+pZxWzKqN
 z/X9mXbf9GI2DGW1ksw==
X-Proofpoint-ORIG-GUID: NWCKqzpzluT7p_VT5ycdnoXNPHjZrQRb
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a7a77 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Hd9Zl9E929xAm0mkfwYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100040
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

Qualcomm boards such as Nord integrate up to four NSP cores. Those
NSPs have a multicast widget: fabric hardware that lets one DSP write
be replicated directly to the local memory of several peer NSPs,
without the write ever going back through the CPU. That lets an
application split a single inference graph across several NSPs and
have the pieces exchange data between the cores they each run on,
without round-tripping through HLOS for every hop.

The multicast widget's resources, such as its multicast id slots and
the local memory they map to, are shared hardware, so before any NSP
configures its side of the widget, every NSP's resource manager has to
agree on exactly two things: who else is in the group, and a single id
shared by all of them (the multi-domain context id) that ties their
individual setup/teardown calls together as one job. "Who else is in
the group" is just each peer's hardware instance id — 0, 1, 2, 3, and
so on — that's what lets a resource manager tell its own multicast
configuration apart from an unrelated job's. The multi-domain context
id is what lets the resource managers on different NSPs recognize that
a setup or release call arriving on one of them belongs to the same
job as a call arriving on another, so they configure and release the
widget in lockstep instead of racing.

This series adds the kernel-side piece that establishes that peer
list and shared id for a group of DSP sessions: a multi-domain
context. An application that wants to split its graph across several
NSP sessions creates a context listing those sessions as members; the
kernel assigns the context a single id and tells every member
session's DSP rootpd who its peers are. That context is intended to
become the handle userspace passes when creating a dspqueue, so a
single queue can be set up spanning all the sessions (and process
domains) in the context instead of one queue per session.

Add FASTRPC_IOCTL_MDCTX_MANAGE, an ioctl whose "req" field selects
FASTRPC_MDCTX_SETUP (create) or FASTRPC_MDCTX_REMOVE (destroy). On
setup, the kernel allocates the context id and sends it, along with
the identity of every member session (instance id, physical id, client
id), to the DSP rootpd of each session.

Patch 1 adds the per-session instance id and physical id this needs.
Both can be derived from information the driver already has: the
channel's existing DT "label" property (e.g. "cdsp1") already encodes
the DSP type and instance number, so derive instance_id and phys_id
from it directly at probe time instead of adding a new DT property.

Patch 2 adds the ioctl itself. The caller identifies which sessions to
group by passing their already-open fastrpc device fds; the kernel
looks up each session's instance id, physical id and client id from
the fd rather than accepting them as ioctl arguments, so it can only
ever register sessions the caller genuinely holds open and can never
assert the identity of a session on someone else's behalf.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Anandu Krishnan E (2):
      misc: fastrpc: derive DSP instance and physical id from channel label
      misc: fastrpc: add multi-domain context manage ioctl

 drivers/misc/fastrpc.c      | 417 ++++++++++++++++++++++++++++++++++++++++++++
 include/uapi/misc/fastrpc.h |  22 +++
 2 files changed, 439 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261210-b4-fastrpc-mdctx-v1-fixed-0c2602546002

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

