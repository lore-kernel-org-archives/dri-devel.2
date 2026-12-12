Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA363606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAlNjyp7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QrmH5pdA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28B1310E4A6;
	Sat, 12 Dec 2026 05:25:29 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1262010E493
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:14 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58WJt2602749
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=cgpXy2I0mWfoeDil/DjFZ3
 V5GGUnlUYBOrbxyYxsfjE=; b=iAlNjyp7N5LrjqDPqdb27n3z6eE+NclqLs7jcn
 qXh3WGzeRyZZO1hMEwzLbndYUQPuTxgHvJ+qpQcNVzgGXNitSwjCfxnXs/aPSLgx
 URVKPXWzbEcKZYaKjZB7QTrG1P+bCEE0iqiPPupqf6450dD83rRkhHHV02gotK7Q
 Ck8lD8KzjYxLGusjyZFubM+8pAC634Vdp4O5AAPCfkVObQEPduSZhk+2vjyX3daS
 rOR6EqEb2VLI+hZqNjp1mMtK6ZTn8T/juO0K+/TBsT2t0lVFHVmMooX8Iiao5HxB
 YJ8XCWfA1KiapoQU4a2CI+qHG3bntis/JgrRgtU3qxgAOYhA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt01mq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 05:25:13 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e2baaf7599so2181190b3a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 21:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797053113; x=1797657913;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cgpXy2I0mWfoeDil/DjFZ3V5GGUnlUYBOrbxyYxsfjE=;
 b=QrmH5pdA47EJcCby9oc/BWOoIOk0jLV3tiaRyfpN7xHJqeX/hKLOTu11SVZ73rBWvm
 ehoUhjoQBI02fX3Enl34EGKa6Ea2VSljGUB0BPxegmbFXPhWAwPQWhDhfvndpY8Vw5OB
 k/Qx4Sh8Ixkw1H2aL1AnJSa+VlHgOwr7tAl1BjGGEPKK7u7HNg9sHwSOZLyXBrciie4g
 ehsljgJpI2Jq5t7cUYZXTuPfqOaj7f1BQzxl7Rf1zxUulXrx8Hy0i0Q7FpLV/y38VqsQ
 K2OXWesciMg7DArpFZ3JukcNbA1z1rQSrDAsQDTZ1S7fHRoC+cFRg89oe+g3eGi6/PBE
 UzQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797053113; x=1797657913;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cgpXy2I0mWfoeDil/DjFZ3V5GGUnlUYBOrbxyYxsfjE=;
 b=PJscUxMygZ1twzqI3cucl56P0WawbBwjltaqVfaY/zUcDeKlfEQNAEX7O51OfO0hrh
 DwTzEhuGk6GCKIRbJZ1PhCyt1aCkqEznMmfbcQZ+i95MhAA0hQdKADMG93n0OxpyzXlO
 EYQuKaF7XXddAAru5RPHpgTQpyAJp+5EoAwQhZrcwefzcyuBq7m1m/fD/OsVgn6fyXtS
 zxzgakdCHLJfQ/0iA/5f/hZnNBOeQW5fgq1hGM7h3/Bun1Ol0cBqZ8y18Z4xgt9mk1EU
 1wj+V4nYJKP9zXxk8x8I7JG+ux4hV+w260qBdJovnriH92NCKWLOjGHmk2YTteyukpg4
 h8tQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEfDkppV14+C30uEIkj+gAkn+kxdW6LDNI5kSCxyE0YNPuvgIED7Rf6DfxdvMJcUR/DruP7gXrkPR0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHF+a/G9+N5pKNodeQ6B+V4eox7nJwuYej/IduGHgOksN2MQCeb
 irckcQPp4OfvYMzOUh8md79LDrIC+2MdVRZKRgmRMzQKi4til/Ck/GCJ4YgyZ4dthcPME+rxu91
 7PEZOCd4M3cHxMXd0CfDhNcOzxDZeiQy19K7GGBfuDJHo7rxOopDSCpIBg8b9KseJIHuCYwk=
X-Gm-Gg: AZFdTZdn9GHZdgwzyGtOCDKECvPsWh585zqfmQBO/Co6VHm23ezZ+bh+xbkuE/pgcFr
 1Zg/tgeTnB55j69SOblmxcCsfXYTbMVxBz3ziMHO0n7DUvVXut7om5MHSdtikQrg52GiJEkc7SR
 NwtEHBuZfbeRvhj8/QrLuVtWoAIT/on4kuXx3xTPSqwdNBd2GUY1xgqSOdQSuvNk4ugYxR8ngVG
 cPH3YQU3MvEAaFm+snXcri8hB1ZKWkT6t4af/f/BEumhthE8eRQPU3GXN7JCpx+xfrlnl5gQgKg
 6PCwXqsI2MfAgApGzMfgIoq+XQ1QhvSos+xHM2pIM8UKerUIZZWVA1qi8d0hxETdmgrsBGPTnWl
 I4aTmP9fFv1RleNvQvlBwoQRhtPBYPHkB5/96B+MSTwCfEUWyjv60wgCB0nA=
X-Received: by 2002:a17:90b:2e83:b0:3b5:c67f:1ab3 with SMTP id
 98e67ed59e1d1-3b8e05bfbe3mr696363a91.12.1797053112799; 
 Fri, 11 Dec 2026 21:25:12 -0800 (PST)
X-Received: by 2002:a17:90b:2e83:b0:3b5:c67f:1ab3 with SMTP id
 98e67ed59e1d1-3b8e05bfbe3mr696328a91.12.1797053112352; 
 Fri, 11 Dec 2026 21:25:12 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d7b7dsm6839613a91.11.2026.12.11.21.25.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 21:25:12 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Subject: [PATCH v2 0/2] misc: fastrpc: probe-time DSP capability query and
 unsigned ADSP node
Date: Sat, 12 Dec 2026 10:55:07 +0530
Message-Id: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALPaHGsC/2WNQQ6CMBREr0L+2hJaKhRX3sOwKPVXaoRqfyEaw
 t0tuHQzyUvezCxAGBwSnLIFAs6OnB8TiEMGptfjDZm7JgZRiIpzUbNBU8TASivlUZZKVdxCkp8
 BrXvvQ5f2xzR1dzRxa29G7yj68NmfZr55f6MzZwWzTaPQCCGbujt7ovw16Yfxw5CngHZd1y+MO
 cg6tQAAAA==
X-Change-ID: 20261127-master-3f445438861f
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, quic_bkumar@quicinc.com,
 quic_chennak@quicinc.com, dmitry.baryshkov@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1cdab9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8
 a=COk6AnOGAAAA:8 a=e5mUnYsNAAAA:8 a=8S8_0dhFeDM2a_gVXakA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=TjNXssC_j7lpFel5tvFf:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX1cYzDhOYy2Kr
 /1lQe5k+K9wxISKI/hC/+GZitZe1falhw77lUBPiJar0PL4U+NYdRGCZ6C5N16iIVycBY4lck3n
 izAhlzQAYS6JSWIQ5OzgWTMpZKFD4ffHeviYU10KNhSOT3ohnjr6b39d00hwC98kG4VyG/bkxQi
 Hw5mxOIEZzU/svtwHsgedRKo40UIcmmBsU6VrXZ7ba/tAGw/WKQooYabFvPv4eLv/056T7kgJ0D
 6X/GPCfLzSvDlixyYj/Lj9VvIpMIlSW2OjmUgwymmOyDYHmTu0k5bbzSoRwd069UgX9p2bK0BgJ
 7fLB3vjLteAc8ZMgw9Od3Rl7VLGK7KeSCZ3fvhxivU9TSjb9pIVrlGmNWwLlYP2N4OOH/hRWi2y
 HQ4to4mhQ089EytAq2mIcISMBpIWagBaY1lD5U88lXJ6jKbbfHYtjb9QynsZy7SnTZtnNaP+QHM
 Ul31SjR007vs/mgL5Dw==
X-Proofpoint-GUID: m3nZ-wC6e3F3jTxtlvF_nZvw7-MZCpNI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfXwLea+gVPO3oz
 EDcV3llQZnb61uQdTyCr3QZbwGQrc0KyfZQj39R8jjak1YmETkdWaXJx2aakjwMhqBeS/KD8Hbz
 Y7p2AuL/UORMTUuBODJDFM5+DrgxQew=
X-Proofpoint-ORIG-GUID: m3nZ-wC6e3F3jTxtlvF_nZvw7-MZCpNI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120021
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

This series moves FastRPC device node registration out of
fastrpc_rpmsg_probe() and into an asynchronous per-channel workqueue
that first queries the DSP for its capabilities, then registers the
device nodes based on what it finds. Probe no longer blocks on the
DSP responding.

With the DSP capabilities known before nodes are registered, the
series also starts creating an additional unsigned PD device node
for an ADSP domain whose firmware image reports itself as
compute-capable, matching the existing CDSP/GDSP behaviour, instead
of only ever exposing the signed node for ADSP.

Patch 1 does the probe-time refactor (capability query, async device
registration, and the locking changes in fastrpc_device_open()/
fastrpc_rpmsg_remove() needed to keep that safe against SSR/remove()
races). Patch 2 adds the unsigned node for compute-capable ADSP on
top of it.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Changes in v2:
- Move kref_init() ahead of list_add_tail() in fastrpc_device_open()
- Fix checkpatch --strict alignment on the alloc_ordered_workqueue()
  call
- Rebase onto linux-next
- Link to v1: https://patch.msgid.link/20261127-master-v1-0-f998ec22497b@oss.qualcomm.com

To: Srinivas Kandagatla <srini@kernel.org>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
To: Arnd Bergmann <arnd@arndb.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: quic_bkumar@quicinc.com
Cc: quic_chennak@quicinc.com
Cc: dmitry.baryshkov@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org

---
Anandu Krishnan E (2):
      misc: fastrpc: query the dsp capabilities during probe time
      misc: fastrpc: expose unsigned PD node for compute-capable ADSP

 drivers/misc/fastrpc.c | 337 +++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 284 insertions(+), 53 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261127-master-3f445438861f

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

