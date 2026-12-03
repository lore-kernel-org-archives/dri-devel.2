Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC8A606A334
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWoxeLx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNRXSoLz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6AE210E3C1;
	Thu,  3 Dec 2026 05:41:48 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6CD6410E4FD
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:41:37 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3369Dt707869
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 05:41:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=g7V6H/YLX4gCsvC4A+qzLk
 PkgSQTCDkOyUVTi+68JXw=; b=UWoxeLx3r6vLiak3f50jH5zBaz5W5AY2fBfg3F
 pwD2rs+/8RHV4FhUbdfVHA/PKDAnDWXr8tCQbQlOWHUKnZ8bdoZUJxFSCtw9Dbm6
 G2XhvVoDFi9CjvkDQtIhtyyLpPgTEbrjIG9GD9r2S2Tp/LGGjS9+BsaL2O0dikb1
 fnB22JPD14ETDyrZ2gHo67PZZto/KkXz76p7hVjLn7YTlVL+QkTfR7uOvO/gZUOc
 A/xVmEKPTgBWu+Ex7em6FBcrER+p0sS2+GyS8sza1P/EhoUm8mipox5xEEIbXII/
 nnK3wVLu9DPhOIXES6BC3nSwApQRALkrKjQxIxMUcfvijWNQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtaka6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 05:41:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2ee2d612733so5460865ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 21:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796276495; x=1796881295;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
 b=iNRXSoLzyRAavrn7VxDOchUiuQ+Ovk39Ax593bfrBWHPO57TM7oQzxMwfQ/QvtqCGV
 RaIo4oZAW4h81mcRbG39juxHzkBEBnMlMKP6eDjCNXu3GJAcfxfMRkcmKsUl1LPBmlD+
 CR/0L0AbaI5qGsDq2L1epv6dO1nMczqcnkHGp8Tj1tKqAbtZsN62kMtISR+WRYNuPqUr
 c7xsOKEUl0HXXRk47nsKJOP2cD3JGzniK6Y19vFsSlTTdTeHTUPhpusHJakPOanoJ2f7
 dgPZvG6/fnHbzEpNqAR+UHcVAq9Z4oV9zZiQtxxkqXIGUt5X0mL6/MFSIf1vHkRCY6FZ
 SP/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796276495; x=1796881295;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
 b=17uc7QbMiCDR5pYL1CW9JZn5R3+ka1dHUgC551HpkJlSDF2N+09cZKN8L58k7iQ99B
 mTw46QgtB5mggPXbbYgMD7YLRxYEtd9aCm9nCuEGiKleAOM548zM0o/+jfegnFc/Ld2n
 qNgsi+uPJ8RAsR3OC24j/dF7VxbHpQG9djPlgc/ELEQTWexCZXz7pYjYSLu49Z25rPiI
 4hD/+UmiU9E4cpIKcw6ULhD2eehxY9Lu0RRb9O3H0kiOFc+iBjVdW2yhPXKmu3nlS4Ti
 nUQUcbMNEOtbCQAeVw8IW3R/IDgPKjt+T9Cx+1QI4GMJ4VZcq0DYJc6RKig31DehyqcY
 fWmA==
X-Forwarded-Encrypted: i=1;
 AL+hErHg3M9WcTFObG4v31s/ASaJS7RjufvhZqz+cveyZ53xf3nNZr4Ss+xFom41fdE6jPEv7yYxzmDn0DQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z83Stp5NUA93oEVE/8+xq+8JFQFBPif93qqwAJn+mG/Ay+XO6hA
 5lgq0a9d3Z6wCLSMikbYo775dP4VY+aHJa24M3z7TwZb/gpwbMQYOlTMWarDunNiFbtQPz+Rbex
 byTZ8rTQhcevevdxQ3+ZkQLpmFVp/SXTTbPBQyyi+iYQres0iCy/+HpWoef5DZoQvONLdFiGDFg
 IGnlI=
X-Gm-Gg: AZFdTZerCYDC7xpZOr+hVAMr97KPv9mGIyptoSgl5E57CIxJiYgKVFeE3MX63UTU1zA
 F/MVrA0ajTBJP12N1ZwYCeNOj16bILduKxH6fpspyaLIHc6Dbywp9aoCLt2fRLY6sBr/rvZbIpt
 C84/6PiF15RmVjgZ6mi6N7ufuET+catu0Yyfu+HMpsIQ7UrHqxyTpVC/4hKtC/Zbul+L+Yiqd7q
 jaVWXZRJRT4EPDwPVSmE3EWB4gWNHDz3BI6FZVs1hJKtBbD7QU1hEVPYyXTxYayFSFKW1wEW/86
 1/HCd0aUqBKrySJQgzcp73oJK6LgFpCfc7TAe2HOk1xd9qSuXuuq5dFWXo6j5V/HW3e0x60vjtM
 FWcjbEysMXPm4MnkHcwAB6wZadT4h9vJkHfLOXlpfZ+k1jkT83mkb0gMC05+ZDLlkaHMzMtYZXY
 r/YyDt0w==
X-Received: by 2002:a17:90b:5685:b0:3b1:6689:a016 with SMTP id
 98e67ed59e1d1-3b5cb65b942mr725482a91.16.1796276494887; 
 Wed, 02 Dec 2026 21:41:34 -0800 (PST)
X-Received: by 2002:a17:90b:5685:b0:3b1:6689:a016 with SMTP id
 98e67ed59e1d1-3b5cb65b942mr725468a91.16.1796276494425; 
 Wed, 02 Dec 2026 21:41:34 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:41:34 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: fix session setup and teardown ordering
 in probe
Date: Thu, 03 Dec 2026 11:11:28 +0530
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAgBEWsC/y2PwZKDIBBEf4XivAiii+KvbOWAMBhqI7gDpqxK5
 d9D4h67Z/pNz4NmwACZTuRBEe4hhxSraL8ItVcTF2DBVU2lkKqVomPe5IKbZRumGVhCV/NxYT4
 cbBR2kHronW4VrYANodof+M/l1Ah/e71RTpPOJgOzaV1DmUinRuGEUxK0VaoFKcdx6K2Zu++uV
 zC7QXswXr/Rn2BBgIlcS9nyxPkSSvMLGOHWJFz4ts8825XfQtwPfg7eOzzXvoH/v9FUh/iELMJ
 R6OX5fAHmPGAdEQEAAA==
X-Change-ID: 20261203-fastrpc-probe-ordering-fix-80c72974d916
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=1751;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=xaHHnbxNncbg10D4zQDCFFpGhzSU+QhSGvZemhq7Unc=;
 b=VVeQ8wLLVapydeNRZXiaD4Jf39cCgG/6zoNoEFRRbbjqOw5It2xrRQ53xSkYGej9lFuleX/u3
 0V5esDywLCtBkJgZwuQMrW6Zu+wG6XeEOocCpganxllz6/UBn/6VwKR
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-GUID: 631PZoSBpcMal1Y82iO8Ff3lnnnG3xFY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfXz8ZMv1EVH4kh
 2sg0leBn0LRItJCsmz9dEY6+Fa4DOkOa+6484jBQSfX2RkNiXc65/MW9EmYffvunq/OQhGAwsPG
 XQnCjhYunhvXaIJLwP2IgzPJN9QdGSk=
X-Proofpoint-ORIG-GUID: 631PZoSBpcMal1Y82iO8Ff3lnnnG3xFY
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b110110 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=0Z_WDeEtUimSRE4mzAIA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX22jdg7F3e+ti
 /4Fy/TDnnyMAF+P/e98lXBAPAm7wIMlJw+QlhoKT4yghdZji0V2WKu7yVuxI/p5Cph6dXfYjEeO
 VB3K9pVD1G2ivNete4Opw5JnCjQ25bItyILtIfskYFi8nXDAMm0QlZVpT/8Zo660G5FPx2V6b/B
 GkLVy4Kv5Em9rxvHG+fWwvYTyT5Ye9N593eRKQjLspP5dpstdyf50bTBrlgM1aR2psa4sZLYYgx
 xMJNmQLlxC4t5ueVVCLfm00Vf7R49GXFqDzj/+GN86sX5XLXK40FHXI7OQeKLBp1beqFt6wULl8
 dpKnDwX/333XvyUNr4W1R4azAK5rtG+QqpLnRkxAW2IWDbEX272iw4Lsv74KuE63p5fK/uMRUeS
 rXEsqdirJly08cPvZOHOsjPhj0Vjr8RrdvCI+OzsvdbV/DFS/Yo+7VPtRDG0kiAUW6v1gRV+ACt
 sz/9G+UG9ts0Zh+nOgQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030022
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 112dc91edd51 ("misc: fastrpc: move ADSP duplicate session
creation to the driver") and commit 81b3908cf7b9 ("misc: fastrpc:
iterate CB nodes manually instead of of_platform_populate") were
developed against different layouts of fastrpc_rpmsg_probe(). After
both landed in fastrpc for-next, two parts of the probe still reflect
the layout they were written against.

Patch 1 moves the ADSP duplicate session creation ahead of
fastrpc_device_register(), so the session table is complete and unused
before userspace can open the device. In the current order an open()
can fail with all sessions in use, and a duplicate copied from an
already-allocated session is created with used = true and can never be
freed.

Patch 2 switches the probe error path from of_platform_depopulate() to
fastrpc_cb_devices_destroy(), matching the helper that now creates the
CB devices and that fastrpc_rpmsg_remove() already uses, so the
sessions are invalidated under the channel lock before the CB devices
go away.

Both issues exist only in fastrpc for-next, so no stable backport is
needed. Feel free to squash these into the original commits if you
prefer that over applying them on top.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
Ekansh Gupta (2):
      misc: fastrpc: create ADSP duplicate sessions before registering devices
      misc: fastrpc: use fastrpc_cb_devices_destroy() in probe error path

 drivers/misc/fastrpc.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)
---
base-commit: 3680d0d62e9c661e228874cab35346ebd79feaf9
change-id: 20261203-fastrpc-probe-ordering-fix-80c72974d916

Best regards,
--  
Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

