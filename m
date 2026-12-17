Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC184606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Py6SPqb/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ValBNBcH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B044113198;
	Thu, 17 Dec 2026 15:30:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44CE51131B1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:04 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHFB7Ak1828183
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=0uFNZkZHC/lRGaco3AH2Sj
 FDrWqKkm2JYEgG3GPPdQ4=; b=Py6SPqb/XGbwygcbaHgMNToNtRPJwA86/Rvujq
 t9SsiDMIyKJLDaZQ7tioncWoI09KXjScaUvveWqpPmvKutY73gnMBkp6JVyOVcDc
 fzKe4X+kJVsAFZ7UuvSiNvL86nBN/e+kRsIeiiqg8PdMYUuXAgLW4WHlmPP/QtK4
 V4AvlwSRYw2o59FE4VjYisD/DI9TiOatl9G4IPGw4hA8DZpVPbsnVLpIGJH6ppqC
 R3ZDdc96JZ4+Ukxvo4cKZ8x7TVPRHrSzGW4BIO/lemW+KK+B2YKz7iJpSNfhaQpM
 mmIDtXKNzYaPw/cJpG/CNx/DrIz7xeWRKCdlbjj8bNv+Bhtg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvehdx8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:30:03 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94e09c4d687so149765885a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797521402; x=1798126202;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
 b=ValBNBcHZpCp1myoO0rVrgtGN3Ms+LvgrB3knWNr2CYvRWJLmoYiD/m01Iupu/02TS
 1Y6xWgKEc2uqIDiIrjAVgvjnHgS4pg6zCfXLhyNsy8GkVQ5QCidAeNgLkTcV5Q/Y9Onb
 BFLUcKtHg+LLh0nAY+Uwl5s28A8+uB6u8w35pIEPqNzAyBgGJwvpWr5kNSYPTs0VyBdV
 FW3kjFamzSkW2Q0W5dM3KzFLAUtbYtFQm9seY/rGz07/jnN4poDC3QzVepmbfRtQUcLZ
 i1grgdjlYAzhx/lfIiS1RBpbVs/xCgU76eSYLDRG1VaVNST1Hq3lR36TtU5aU9s+q3K1
 z+vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521402; x=1798126202;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0uFNZkZHC/lRGaco3AH2SjFDrWqKkm2JYEgG3GPPdQ4=;
 b=s8D/NH5QAie5Q5P5uoXeBba4Czq+IQOyrqi5L/FpBNYg+QbY+1YdRqOf4d17aKNIQl
 vo1mEGfoO7fp19RAZ4/qc0AX5ilqZl6uJxi9wOsFcfv9MS8FwaPKxksy3I95lFJhKBSm
 nvkGr+igcRqjVC6LZTcfvJ8rkYQf3enNIipeX2jzxaNaJZef0Y8L6l69LQPYI+GrhpE6
 fA54kLIKYlc+K1gkROoxh368uT+F4bBCFa1VENL+ZsfpmLShq2ck9V59u8cdkJyIP+NG
 DuihJupHn695Yw/YRO0G1kHz1VHovGRsEhjXpNO3M3VFUuNgTzU908twh5S0w6vW2GwQ
 32lA==
X-Forwarded-Encrypted: i=1;
 AL+hErEeHMOY1f8O5EVUrRk6rlbJkp+fS3jMs9tgERAUgOsxgwv94mbfdUCqPQ/kD9ezn5nhQJ5WszSyoOE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH1FxmLH/sJXWnO+QIhRxoWnAF4HacXzheRVf5pBxFiCSuS+9qc
 4cU3X9Zz6RSAJdk5er3OllB4+ivCAieyllnsGSUDbMDWIgvT5FYMd03cTRdVeYY3E7BsSwtxBdw
 UzAuSoCL8QIDMInizcoHLoU/KX+/mUUvRrahQ7aQBPJI7pMhjGtTRkTI8OQz+tnso1RW5D/I=
X-Gm-Gg: AZFdTZcv5EtWmdcgza1J/LoGCNfWTRJ5wBqIkc4cNPZ5Zn1yUV6SUHj+g7F5A54wYOg
 fCGDS2YrOxJeYz3fjwfYDvOvJDQsm1sPO3E15bsFKKn49bAw+G2niuDJkm9Ocshzx8vrDPzGYYz
 k9dcGx3k4J5fYYZCzafQTUdHPt4SozW83ExdVCIVV+M0KfbA8wj/G0PIaVqlQhDjBX6jzSV9RF4
 Hszz9b2NdLtH7g8KZdn37DNtIqkMOhJ+mPZ4e+OM7EpUTeOGEXXg11WYBKzdcZarYKarVMj6t4D
 jePVcyJ/Lvrli7xCmP9bqQDFqDh7f7FJPMeKNGTr1wOzmihq7nTHV9WN28oXEaXhEXkCxXjDvEf
 GnBbRpQWUogqNLA04A+w6XRKxnGUhMUZrdEE/hwcA84bsth1USJ6gdwhhT2lUKyJ7wjVnhfCChb
 QRwRGv970kg2ZG06GYKZmgczacVMd1uLJ8Aj3MmzZ+6HL8K60cqjJ4fKt6XfzWB05Bwk3DA75iA
 g==
X-Received: by 2002:a05:620a:948c:b0:94c:993a:82dd with SMTP id
 af79cd13be357-94f11149d4fmr278942085a.16.1797521402368; 
 Thu, 17 Dec 2026 07:30:02 -0800 (PST)
X-Received: by 2002:a05:620a:948c:b0:94c:993a:82dd with SMTP id
 af79cd13be357-94f11149d4fmr278937385a.16.1797521401829; 
 Thu, 17 Dec 2026 07:30:01 -0800 (PST)
Received: from brgl-qcom.local
 (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr.
 [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 07:30:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/2] misc: fastrpc: hold a user reference for exported
 DMA buffers
Date: Thu, 17 Dec 2026 16:29:56 +0100
Message-Id: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPT/I2sC/22MywqDMBBFf0Vm3ZG8TKGr/oe4CDGpgWpsRkOL5
 N+buu7mwrlwzgHkUnAEt+aA5HKgEJcK4tKAnczycBjGyiCY0Fxwhd7QllaLu/HYdUroq1SaSQb
 VWJPz4X3W+qHyFGiL6XPGM/+9/zuZI0cptRLS2lFreY9E7Ws3Txvnua0DQynlC7UHlUCtAAAA
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1092;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=nM31/VTn2YD01j1cVETxIz3udvLigTJp3u6MXTL5aho=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3Yyaz8ewP8xQvG0p97QZ1DBCzj2IR7Wk3o
 dS/VzSi2pSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 wz8ZD/4mTOCR2ii4YVgV7BPqw9aypMNW9OOxVIz+FSj06dDC1DgLZGXehD1+w5pVTUflBsX9Bi/
 B9dY8DyywGrmjsk9mGSDJBTRu3hs9aIUbD03UCYYGV/CjLumOfAECg6EEMWh9ReUD+RRAGPapYV
 byUASAW9dJ0NfWSQ3IJq1RqQJIGQFYZ3oKAGUrKiYZlDqQhgdHvMDGqzi9S8nNo31XSCHLqXGDK
 9/SP1llWgB15Rxee2eQQX4p5e1FPo6cqXClPqg2WR2Q7wIm3caKEGlBII6s1t9fYIrGuVCYSRUM
 6FpqsrpafqZreHC8xj55QgbMt9bW8wil5XHTFpCZJ1AK+la+BCVImoXJDbnTkYafMb2KBvHiXqZ
 AA1CwEZXng6DMUsHfZV8evpHKf9Cu4Ac9Hu+tBrAfJ8I/h7Jz1reGUfC6n8MCLBjvBtMVcsYqx2
 Jo+1Biab5zn5HEkTVBCr72XGzfWmiMNxtCc4nGcv77vaKBzfmGloziW+/+ubkGoy6mqCnKjt0qG
 Ec2WzsA6uRMK02I/7JFdo04lvR4K1+c+5gqZ4xhSo/EZZ7qU6I2WrZKVDx5InDlY5MGSa8lSOya
 tN/DdPdauQQVLM7za1cGhGcqJCJeYEEZMk9CrGh5AFSN8SXWAuvsGtfuNmnrKl6fLdEebJoPoSc
 KA/dAoFR5PjaqMw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfXzVjTP4CDif6L
 Gka6+s+n4OiGYB4IgGOdXjlwf5IjzxSYXu6cNVGqX3h7ry5cnGLteC+hlOa1rCz880vBhJ1txtp
 V88AuNh7SM8KNgkGe0R8xxHn6jtxAzY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX/P247NuuikM7
 ZLa84vkZnZ89aZD3AQ3SJ4cNZqfG3/C913Rd/Cd0ebzPBRPxRucqzEAS5UyF/giWzvqglmqWfz8
 Gckbsb9MAdRxNYp5TzgKkjVjDOftp3xkNEtHt+m8lRsWd2e3xqEbR4zDUCTUQedeyOPanyN8Gg4
 PtqIoFGOoX46FhJTGg1QToYqsvQHkX+jZehnIsSNPV4ckL184mmiimmhX47vjvjdcr3l9KPmO0v
 jij/x7Ke2FV4+OsfXYCut3iKjGzRUnKJW5rj7l7dZBivEAmRt23DrTpaPnz4ipkVkFSLzi7HvR3
 LLI8aP+qoKjSe7IkHn+ssTufaaoM7rCAuwEltrYdosvqtFj63nel7k1ZF21qnabSfBBClr2tFLw
 zhFuyjT/WNXQfkS9/0Axt6QFgeDxKSsPlcPsdPl9nMU8/Xzr8VxbckTQ6COfkdEWMZP9iYe1cf8
 j1KnpMKx3nrKehFnwIw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23fffb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=I68pd5pf-YxvwJIoRd0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: jDEDG0DiKbFM8eACUihIRbCiHM7BJLj5
X-Proofpoint-ORIG-GUID: jDEDG0DiKbFM8eACUihIRbCiHM7BJLj5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061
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

Fix two lifetime bugs in fastrpc found during the Qualcomm Seca bringup.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Don't take a reference to the user for every exported buffer, it
  creates a refcount cycle when the user maps its own exported buffer
  (Sashiko)
- Store the raw DMA API handle in struct fastrpc_buf instead and drop
  fastrpc_ipa_to_dma_addr(), which becomes unused
- Add a patch pinning the module for as long as the fastrpc device file
  is open
- Link to v1: https://patch.msgid.link/20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      misc: fastrpc: don't dereference the user from dma-buf callbacks
      misc: fastrpc: pin the module while a device file is open

 drivers/misc/fastrpc.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

