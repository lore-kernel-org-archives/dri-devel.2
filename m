Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BD0606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agGIRsIU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GkLFf2uX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9447E11351D;
	Fri, 18 Dec 2026 09:58:31 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56AF311351D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:18 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BI7Q97K2015425
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 a25C9e6egg5rURQcQCb2t0ovmrfJ9wonAKgvjsVf544=; b=agGIRsIUrbfqs48E
 X9qe8k+C7rmYEgymw0ycnXXYZt7JjkjFZW5JQfH7j2sA097IBGFiwRNZnPu8/oW7
 6LsggPFYJEgEv1oFYimLuZDHcQb4Op0d3fXXWBXpzkATTWyw36pgztj9nOpvpoOE
 cg8QDiwDPE24jq7lRbp21PZyGCl4gUpJE1AwfvL8i4DNH9/m0CBiwv3fneIOBUWB
 8aUCgzB4vqkQFikrJtDFwD8ZG9oTpnqZfgeLBn2q3brkwZRuGwvegXoDRFMIQfDh
 wzscyhYuYvYdFeMUxtxLVIrkpSK+bOR3E3Sp8eJLZDhnkokRLDKnR4/82a5u7ryP
 Fjuzmw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab2w2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94c91069873so370111085a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797587896; x=1798192696;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=a25C9e6egg5rURQcQCb2t0ovmrfJ9wonAKgvjsVf544=;
 b=GkLFf2uXXV1ZCzSccNZTvm9p+lq6gsn3QwwbboCqjvTLclqB7H9wsaNfZqnMFm2Dr6
 cplTE+txx7UqentPC+4LOK9FQgSfubMAuIbX/sMJVdo4J7ruhW3lcox79phtsDAEEqlf
 EuPuNENwgc3Dc568LcakXSOfBDIWSeEGOAXaW3AKG5a6aIQk/7RUpJtu3+S+hxxiwBE6
 npOkW96OSxDd8Av2lPVOV8GL6tpFqAmLb6hVuNJAEJ+3Bx1nWUMOiqN7vP68GNY2LJsG
 2fL3eV84q3dqCH1UII7AnES/t6tH+Ej2EO2Oo5j/R5JmG9quM1Yv/mA13/PMXpIyXSK0
 cd1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587896; x=1798192696;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a25C9e6egg5rURQcQCb2t0ovmrfJ9wonAKgvjsVf544=;
 b=RUidFpzH3LCNvw3L+v9bbgBPsN1bPe6+Q2+j6j1HUGGmqj3kNHkcIia+E/3bRGm9QK
 Uj360DZG36ZfkpJ93+HPPzDbXcRkeOR36QhDjBy829EVnsV72smjVdjkPFivSPQVLFPj
 H+L9lq6zoBmsYSqRT5QqNN0xfLOB1WzM0/OVsKPRWcbNeveTyZWw6I+0F+xgSTEMcYd5
 XpQxGYljoV++xI2kZcTSjgFPiAVAq1jfjcfvMupiXbTl+FGKy2yXoYmiZvttqmfSIb3v
 5DlPOEo+ZzNG2XB1D1f1/YS0S48abqySNnAdVc2UCv4bilU48aiYc1FTRhHt7Fa/fbFx
 vnFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFb7mOBTPaPO+O2pA5g/VdP9dUl+S4YYLEshjjEi4EBuYI5lxviBhHHA1xPPZPNRjS1c4tHjJQnSjA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFkfYhpBbKq1Tm/SSX95zjzeryRX0MOJ35/LWMd4TBuL6qn3d4U
 bO0C6MxOh+TSTsRaJKdSrsB7w2bmFnDnYUqM5QHwGR6EQppBe48nB6TWh4QSLZx1dnSzgxJT4Jl
 AIOd5MsuAZDOcCfD7mdJlF8D91pLzKGSOpxnmtVldVAzQY4hp1lY8tyKzuXmf43RF5lZkhlI=
X-Gm-Gg: AZFdTZdd2QwDdAMY8KrmyZOhTkJNYeMoo0u5hTvURffK4rF5W3zoiizuAHeuFSUyGOV
 5KsV0ZFBeJgOG2HJrmhc6rJ7RL4iZ/ELW/capCQO2pbUiP36OahTfzfxtb1fgtAk9iForho6GM4
 zRQDKAnr4YJrrjviOEKJt55sMios39Prnx05TKLj/np4qm20WEARjwiQYGxsiUzw5rwXjlnTbXd
 nNDY06BIj2xtAlelicp9xmaJId75sKlqcDwZn5sLkZu4tIkK90blgP6e7UZzipPFs9Wzi+I4RxU
 Hzb95b5IHG2jnmBDLNCEv9+QO3KoUBigU76OY5VscfMo62qhSFriPXOCIZBClUDw7wpvH2800JM
 zZKBu73NEyPSKpdcJ/5vJt6Ct9e5hzfQZtRRifDcjrSApxlkVG3z6YMJ69FDga6mlf9VEz88WMN
 RTvv6Rqbd/RLFL
X-Received: by 2002:a05:620a:a194:20b0:93f:3e45:a419 with SMTP id
 af79cd13be357-9504dec55f8mr238793085a.38.1797587896560; 
 Fri, 18 Dec 2026 01:58:16 -0800 (PST)
X-Received: by 2002:a05:620a:a194:20b0:93f:3e45:a419 with SMTP id
 af79cd13be357-9504dec55f8mr238790885a.38.1797587896073; 
 Fri, 18 Dec 2026 01:58:16 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecab643c23sm7349222f8f.12.2026.12.18.01.58.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:58:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:09 +0100
Subject: [PATCH v3 2/2] misc: fastrpc: pin the module while a device file
 is open
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-fastrpc-uaf-v3-2-9715b602b5fd@oss.qualcomm.com>
References: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
In-Reply-To: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1091;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ci56gh00dIcxLZFQvJldnebvV+pKcXknVbu41RzY4/Y=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQOyuwOXvqfgwW6KFHcE/16D7cU4IiXlSgSR8
 oaPtis0zkiJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUDsgAKCRAFnS7L/zaE
 w7ZeEACtzrLjmR+lN/ZV0mD6B+9Frzujf9E0ccUfsntNbmoPyyxvqF5xdYR5qp6kWYLEOT+5QBf
 y1ExmxTF6hhZBPo0g4K2xlIEjswI6lPZERe9rT2s9Q70epaH/NF/UUVHUEjT6akXY30ZKvBYOtp
 jfgg9GmEY/v5YJAhPShEl1eBmwCnhKdKj6eP4WdgOMVvqGLEmMMYSgBsiM17bXgA9clk1eR9+Lj
 kpVh6nTC5aNQbGyULSCcPx66y2SWzBQTss6BpslW912xU8U6Cy+Z5G63O9IE094VcYNfLuPmG+5
 F2I+2imNXwKYHwNfCPrSwbi15vHMd4ZBO68jmVwymsif/+yJJcFRJrf4Gch1i5U5NZ8EmaeSaR5
 6RgNXa2OX9PuQG8fk2bNBZ0R4Q1Mvd4kTJgmsuZYT5R8zdhwqYj0OgCEFVmPC9S2ciJJjPew0YB
 czTT6yOKCjIsSpmNCNG//x076XNuqYakdAs70CKq9kU7IF0ilU9O1XBk2K5EvowBamvtsDCX8yf
 BjW/jOEUOVnDo3mNn4U5jvG63dszRPZUSL157hGO3Z8aIm5Ylea/vnlacqxLY6lKmiYDHpot9pw
 UEjdj3hKK/axBnIkmy7KnX/MSjEMY0NDbqQMg/VU+C7D+nkBAAJ4fJ+Ybra6XhcACtJ/l7sESMp
 n/+FK4tnqM7g38w==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2503b9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=w2FnJ8ulBEEaZohKi74A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8fwAgTHe6+x/
 S0jJGyb1ow/3j9Jbyvv7zMlfFpGoth+zgl/myl8KVK5KhZOfiSIL+OfFa2syycuPvha6/hM243G
 rckTGSoamyrp/8urfMxOPKsFgQEzmno=
X-Proofpoint-GUID: iuhdtw3f9ZWIW_2qxFPJiqpJXUcdj6cz
X-Proofpoint-ORIG-GUID: iuhdtw3f9ZWIW_2qxFPJiqpJXUcdj6cz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX0Xukffj2cjcK
 wG5GK5FkbMHw+oQzgFta6r+/EtLEcU07NOfJo7titesAzI3uDBzloBxQifKMbWUkqWeuhSp1r3t
 DHf9Frk8I6OmJaenA/FBl0HtdXHZl2+bObxcy5dKbVMdsmo+5V+OsfJSedaGx9BtFCtLmnU5OML
 YlZnRVQGB00V/h0fUVHa+B+iV7IgxDVtM5ioQWBig0HCUP9ZwMRmET8m0PGWJnuQY3lYLXpBLDm
 gjcaVrfsVmOZfBYiY/eR4+ukU9aHc2qLzi92kyx7zMiPq9OZyT0eLosntUJUzm5pwDgtkbn+rIe
 DlZZ51B+0lFwEqQph6yBCUlGFK305hmXhDAfQcXNvclqYaVcfhDYxK7sy1pXYtnyshE7OtLbmKe
 y+o7fcDLsQKpcK3fi7cFFs/gk8ScMhg8AQlqwjbljz0IuC+OddAvIGIsNJygH1EknwgmsxlN19N
 sLqeZe3hfHff04jSU3g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039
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

fastrpc_fops doesn't set .owner, so misc_open() doesn't take a module
reference for an open fastrpc file. The module can then be unloaded
while a user still holds the file and its buffers, and the final close
runs fastrpc_device_release() from freed module text.

Set the owner of the file operations.

Cc: stable@vger.kernel.org
Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 8b3529ca7b023bb89069e065b7db45c273fae7cd..da13f7b7721a9a9a672e0d06a7d1b0290643a8e4 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2449,6 +2449,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

-- 
2.47.3

