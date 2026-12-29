Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A74606A682
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dxdmail.cc header.i=@dxdmail.cc header.a=rsa-sha256 header.s=sig1 header.b=VuSOlSgF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37AAE10E221;
	Wed, 30 Dec 2026 10:08:37 +0000 (UTC)
X-Greylist: delayed 4685 seconds by postgrey-1.36 at gabe;
 Tue, 29 Dec 2026 13:50:31 UTC
Received: from outbound.mr.icloud.com (mr-2001g-snip4-11.eps.apple.com
 [57.103.68.93])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D21D10F5EF
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:50:31 +0000 (UTC)
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-0 (Postfix) with ESMTPS id
 63F901800635; Tue, 29 Dec 2026 12:32:22 +0000 (UTC)
X-ICL-RepId: 01a2c1c9-90c3-7492-8285-e5798b719a3c
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dxdmail.cc; s=sig1;
 t=1798547545; x=1830083545; bh=CyJjABSpiXJaUr1jNfKribsTFVP55r5xPlsZs8tm9cg=;
 h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type:x-icloud-hme;
 b=VuSOlSgFzvTtyawykqoApnZiRVDq4Vj23j5kTThGluNmNV8LcTdtub1IhEeCHo1m6XuPjxWkAFyaB9PUYSB1LMl4mCrWgh0JNnOACH5jG59iXBgLBlaKhsgoavMVP2Uvjzx51DvqmUGhHc7AHNDyvQc3ISL5qdjtGmB3zkmCXvEF6lJG6AvVtoO39CieL75x82QMzucmdKaqv8uxQpbHSV/QChQ3NGdZ8GuOfTCYKDPnUviBNeUmEUKiN39D0S25ZLTRspIYngUjYYPrp7rgIJCbtGaJBxpkCdUlX6pJADyCjoYzEbzNJi9tfnQgR5WPNSu0/wrm120EvhiEwbPkCw==
mail-alias-created-date: 1790174225171
Received: from [192.168.178.181] (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-20-percent-0 (Postfix) with ESMTPSA id
 BEDD818001A1; Tue, 29 Dec 2026 12:32:18 +0000 (UTC)
Message-ID: <2bc091ec-536f-4a1c-8cb4-c6ef37b860e4@dxdmail.cc>
Date: Tue, 29 Dec 2026 13:32:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] dt-bindings: display: panel: anapass,ana38407:
 Drop vddio-supply
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
 <20261225-gts9wifi-enable-display-v2-1-9753842637b4@dxdmail.cc>
 <20261228-international-airborne-oarfish-a45e87@quoll>
Content-Language: en-US
From: Nizat Mikayilli <nacht@dxdmail.cc>
In-Reply-To: <20261228-international-airborne-oarfish-a45e87@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX6IGFHuOQ1ncG
 er3HBMptlH1sHRm1/tqY4CUBEHUy7i0dn2iNKoivia8fHRsJIUDt5g5AbgsxTim6W5qNLt3mg+4
 AoGPtEQzqwzyp7tJsDcbWyiMR6xGGBo=
X-Proofpoint-GUID: V3LwRQT41azC-EdVYui5owfQ6lahQ8jS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OSBTYWx0ZWRfX3VnD/u84msOt
 8oyZYxBcMlvRXz0rk60PCOZCNmHEN7RRZR1R6cdRCY/rr0yaIq0z8eKPE8921G2kou7svrN9ouV
 N3afMPqUG7/5vEiNcBD7mtIloWipziT5VnU169mrUl5mk0CkvDprRPDJ6E30e9F2fBVIafmIANr
 FMIuugYL5F82/mfQu2ICPoTGf5ZAWMtI4pEzr++rvGuNM7RaX9cXgj6uTG/BcWkG/4T6aP6nWMT
 vWHpJ6NPBHIpgJaiJXmqzocbqQX4IoSKLJ8EoJm4Sw7ELG7fISAGIvT3+Vj+7SfesBbIyiVnnn8
 +2IRRtm8zEHQ4CGNRUT79Qrc3orOGjd9S0fjY8/T7ibkA7pnfgXzbxjkA3Q9pA=
X-Authority-Info-Out: v=2.4 cv=WMTqzXsR c=1 sm=1 tr=0 ts=6b33a857
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=MKtGQD3n3ToA:10
 a=1oJP67jkp3AA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=x1C4zziCqCbxjpHT2gcQ:22 a=ESvdEYpiGPDkpFRVVoYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: V3LwRQT41azC-EdVYui5owfQ6lahQ8jS
X-JNJ: AAAAAAABn4sPhB2zlSsweWon5YC4S2TVbsxHd9IYmsUWz3iydT1KHR6mo/IPftmSYiuu4x
 1Igf6vTKtn0XqREs+zgH1bDwxeSSBoUIhah+4o6H8qffawwWg1KSNHmIaTaEllo731SVjD
 +ONoo9rBEMxYF6itf35ZXOYtsqtVPJnf4LgaYWTpQmSl6j66XwjjZYfpW/ORCpjoqh9EdY
 +pxazFn/1nJbVcbxwFdU9/Antqd0FA3DNyBM/ciZESCJbQ1uZ/mVunsPNQ9JeDJuQddJ1d
 1BWZr9TKhvJvZutiPadhX8Zj58w2wxZ3LKC5WUgxeHiYBRgfvcIrhkBJa4Ok1pZEgSBEXB
 VeHf1+BX5P57+yetvpE+hqQxTn++fyssXzdWj8itHzlohIWHiNHRJ9ZCm7nKnblQUMEzLI
 mtbZJyBTd5VrFn1z7xWJYADWN8QyfXr64oU313fErJYczOxMTsXzIORtbSYep4tczLIZud
 W+e9fhoaVQS1SejR0UIXYlPkkZvgDfhArdmuQG0jBd0FQ48SZ14VwuvsOSnIeVLyhtXyCB
 S+/CScOAH/UD+Psh4V2/kLQOTVcLZ5u030xhK35GzOGxsuSFti1o03mBKIqgqQ33HPq+EB
 PG3gZIOtQN8h+dxQimIaX5IUVpldurDrIx4Rmu56zGg0Z4FjOFCnLzZJ0JYXTeDxXT3ICf
 TZX8w3avn/bfHXrRDlgF3pV0b9bukhjnnFq+a1YnCXJW6QpfjkFA9VbOcjIVInNuPkms5o
 Y0W4YRcQLlDv8Zs7t/46VxcG6VKPosg2r37UMMkYOV9s9KWWLD5feyvp+dMd/GQN7q841P
 IKHESOARGgZtPYbKDQfop6YOjhBbOjzgm6OW/2re9gVc7wtbaqFTRU96/db3RtSr+cXF3f
 /Ikn3D4u92l90iLX0uL0ghKRpoMwn7gfFVSjZLjGtN8WXAD/9/Hmig/RPhjV05roiI3iCK
 rHxKnhH5x06mpxcstSP2+n+czigHmqlpbjb6JWXn+BPUlwpF5Idvn+SJvcuFzvT3eg+PgF
 99c16kMdrCPfbfaCRLpeU8r+LFwwfp98b0vh+P0q+Pl6XONFozxjE/uvBGjM04WvV2g0Hf
 xMeY/lX5GO6rFJDd81eXuGix1eHwuunCFrL5p+zpzgPCU/YJ5B18bppZVuEb08ogCeAoCt
 +ieja7K88XPh32sLLOV6K9846n5V/9ujGwfhBQtrsfaq2FRpMGF0vFGFadn85mrC9u/Cu5
 uDxvUh6zCXBCuQKWqBwZq9DSs3o0eylrh3HFIAtQuBT2CbvRmE2mLx4WpbezXOkUdIe9yh
 a/qFxgJRv02V58MuBDCwLwXUqZPmwOTBdpUCrHikvkI1qXVeUqh9jNuSlSsh/UbheQpTve
 XpTgmMHqzAVmwb5u7bccLE7yfZl1RBXZmNW6YNpfypTf0bPdHbJp7PTRFCnuwl7u5FSrFP
 hjnfNqKxn6e6rk/Zl2Gdm0jQ==
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

you're right, I can't prove that the panel has no I/O supply. I only know that
L12B is the wrong one. It belongs to the touch controller, and the panel still
works when it's off.

Would it be okay to keep vddio-supply, but make it optional and drop L12B from
the example?

Best regards,
Nizat
