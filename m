Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DD9606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 22:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=hfwV4Qdz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93F4310E27E;
	Fri,  4 Dec 2026 22:05:40 +0000 (UTC)
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com
 [209.85.216.98])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 313A610E27E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 22:05:34 +0000 (UTC)
Received: by mail-pj1-f98.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so1002520a91.3
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 14:05:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796421934; x=1797026734;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=KUls+xUAUMbPIIa9PdtYIYVcU3oPRMGv+yOgIRoSswY=;
 b=XXbFNTkTCgGhaZO9zut7ut0dSEp+1IlxjCaBKy+t5WnAT9y3hzwHHL+1smuZo4D5aw
 mHoEcMJEg7hnqXC4IKU+HyYrD/tpvJeVCLdeharYuEl2wzbXrpGbyaShDRRT3Qk5fASo
 F0Zah3gr+MYoKAP92wDNO8AzEV3gH+c89Etbs2LqxZSHwkFYYUf9fr+S84iX3+CNDWk4
 orPCJm0f4Vgz0TSuHe13JSa40ljHAIGALY25mf3m0HiTHBfoWVxX80BTBjkeMjJeTKlR
 V8vkb0P7FKhi5dVQIEXWbiBCRtcbbw6aaJyR/139YhLoUbFJ1m1GWRkgq/45Ce/ridJc
 WsBA==
X-Forwarded-Encrypted: i=1;
 AL+hErEINC9hgHKd7GOJ4RJSuKEwLzWxxpZB3gKkbDZ6R1z8peEYQznuzPV3fuj4Ud09RmlTHoaBP03WIbs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGLilveGcVGy1fH85B1jKcjQG5MzHwenpyKd6triMNCMVpml2Ds
 py0BxARf03wVYc8VAUW92VvCJkrJumQyhwmRFOCtuuOlofginvzg4QIbQN19Wamk6H5ScLJMXG5
 HXF/IAt8bngYNvOtIcAFT+RKqSjxzSpi7bEpmriQz9PuZv/+1QCMepUHSIJR/kjR5Fto3ZqcRDN
 G3XPzlUO6XcpaQAcXFw+zzKqBfQnHp6MPHTLjT0Lmiogdd5mg9Q9hoLB2cgZaGa7DV2EXlnGRyu
 e0O2UJTb71zBawOyVLhFnvlehCG
X-Gm-Gg: AZFdTZfKdKw9S77fdR7brid6Epj7Vc+DX73h3e4q3ITZ6EfHDHRciDz6LI0uL5wwBgl
 9R8Lu4aSi52GoMpxaOqt+aHHuf3Zviyxe/gRJPJ40Tfjr37CLomXb0GbpYZLub2xtPYCT6sAAt4
 eFEMV04DuPmc5CDZn3B5DqrAlB0mY/ZsUkkCB/8Xy/lFoM/zltstk1GgzFtpcKi4XnymB35LlVF
 vrNDv1wWWfJZyLNuyM+BRF5rtU915r5EBaX7QGKuUXaEln4xw3rxd3ESlWqvdX2JaJktKC1VnYT
 nRTdKhyjk+bQkGghkOUYA2vepFEHrldVpadOugHeEaHdSMkNCj+DKi9W55KB2pQE0Ulkc8zuE9x
 2hlN1bY7j2mXGhnSgV3jBsOgapf+bNJK4TaCT3cCfJ1zck8maHz3CRNix0KvENk40xsDtbo7qIk
 g+5PMRLgpQEShEWV9AzznQ+LTKytr7Dj61ytaOlwlm
X-Received: by 2002:a17:90b:53c8:b0:3b5:a3:442a with SMTP id
 98e67ed59e1d1-3b5e0691245mr2965612a91.40.1796421933533; 
 Fri, 04 Dec 2026 14:05:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b61663492bsm178385a91.1.2026.12.04.14.05.33
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Fri, 04 Dec 2026 14:05:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-54af6c38092so18863651cf.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 14:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1796421932; x=1797026732;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KUls+xUAUMbPIIa9PdtYIYVcU3oPRMGv+yOgIRoSswY=;
 b=hfwV4Qdz3XkNiOu/UYNE1n0PE6k5F6xgTuv5ERIMJAbsVruVf74oJsgNqO+r7yZIwR
 Sy+XdjsZYLW6pnWmAU8LLAHwQvmkl9L/VzyGDliJhAFeisDFbDxu3tsCsdVdH6TsScv9
 4Ia3/HwcXHVQ3aZHzEASUJwisFi06I6Sn5fPU=
X-Forwarded-Encrypted: i=1;
 AL+hErGGHKCqkyWqHm3cr/0vAAit3uNSE/csLeB8PZwtpOHtN+E1ttjJAmXqH/23FNwvYz3YujIwDrQz4OA=@lists.freedesktop.org
X-Received: by 2002:a05:622a:a14:b0:533:2ef6:d981 with SMTP id
 d75a77b69052e-55e38c62ef3mr53105651cf.31.1796421932141; 
 Fri, 04 Dec 2026 14:05:32 -0800 (PST)
X-Received: by 2002:a05:622a:a14:b0:533:2ef6:d981 with SMTP id
 d75a77b69052e-55e38c62ef3mr53105041cf.31.1796421931521; 
 Fri, 04 Dec 2026 14:05:31 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05a495bsm32394766d6.34.2026.12.04.14.05.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 14:05:30 -0800 (PST)
Message-ID: <d27f1822-ca7c-4d33-bcbc-807281f686ed@broadcom.com>
Date: Fri, 4 Dec 2026 14:05:28 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] dt-bindings: gpu: v3d: Require resets for BCM2711 and
 BCM2712
To: Rob Herring <robh@kernel.org>, =?UTF-8?Q?Ma=C3=ADra_Canal?=
 <mcanal@igalia.com>
Cc: Iago Toral <itoral@igalia.com>, Melissa Wen <mwen@igalia.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nicolas Saenz Julienne <nsaenz@kernel.org>,
 kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
References: <20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com>
 <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
 <20261204204446.GA1192239-robh@kernel.org>
 <461549ea-5b5b-4333-81e3-e12da8142805@igalia.com>
 <20261204220413.GB1323955-robh@kernel.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261204220413.GB1323955-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 14:04, Rob Herring wrote:
> On Fri, Dec 04, 2026 at 06:30:45PM -0300, Maíra Canal wrote:
>> Hi Rob,
>>
>> On 04/12/26 17:44, Rob Herring wrote:
>>> On Sun, Nov 22, 2026 at 12:47:23PM -0300, Maíra Canal wrote:
>>>> BCM2711 and BCM2712 reset V3D through the reset controller and have no
>>>> bridge registers to fall back on. Make "resets" required for them.
>>>>
>>>> BCM7268 and BCM7278 have a register set for bridge resets, so "resets"
>>>> remains optional for them.
>>>
>>> What does making resets required have to do with removing these 2
>>> chips? No need for that to be in this series. Why don't you just remove
>>> these 2 chips?
>>>
>>
>> This is something I also asked about in the cover letter: is it allowed
>> to remove compatibles from bindings? I wasn't sure about this due to
>> backward compatibility concerns, so your input would be really valuable.
> 
> That's really a question for someone that knows about the state of
> these platforms. If no one is interested in these platforms (not just
> with Linux), then yes.
> 
> Also, they can always be added back if someone complains.

There's no effort to utilize v3d on those platforms these were test 
platforms by Emma at the time but nobody embraced the upstream v3d 
driver on those.
-- 
Florian
